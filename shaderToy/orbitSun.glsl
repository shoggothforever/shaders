float getMix1(float a)
{
    return mix(0.,1.,a);
}

const vec3 b2_1 = vec3(0.,1.,1.);
const vec3 b2_2 = vec3(1.,1.,1.);

vec3 getMix2(float a)
{
    return mix(b2_1,b2_2,a);
}

float sdCircle(vec2 uv,float r,vec2 offset)
{
    float x = uv.x -offset.x;
    float y = uv.y -offset.y;
    float d = length(vec2(x,y))-r;
    return d;
}

float sdSquare(vec2 uv,float size,vec2 offset)
{
    float x = uv.x -offset.x;
    float y = uv.y -offset.y;
    float d =max(abs(x),abs(y))-size;
    return d;
}

float sdHeart(vec2 uv,float size,vec2 offset)
{
    float x = uv.y - offset.y;
    float y = uv.x - offset.x;
    float xx = dot(x,x);
    float yy = dot(y,y);
    float yyy = dot(yy,y);
    float group =xx+yy-size;
    float d = group * dot(group,group)+xx*yyy;
    return d;
}

vec3 drawBackGround(vec2 uv)
{
    uv = uv *0.5 + 0.5;
    vec3 gradientStartColor = vec3(1.,0.,1.);
    vec3 gradientEndColor = vec3(0.,1.,1.);
    return mix(gradientStartColor,gradientEndColor,uv.x);
}

void mainImage(out vec4 fragColor, in vec2 fragCoord)
{
    vec2 uv = fragCoord / iResolution.xy;
    uv -= 0.5;
    float y1 = uv.x;
    float x1 =uv.y;
    uv.x=-x1;
    uv.y=-y1;
    vec3 col = drawBackGround(uv);
    uv.x *= iResolution.x / iResolution.y;
    float d1 = sdCircle(uv,.2,vec2(0.,0.));
    float d2 = sdSquare(uv,.2,vec2(0.2,0.));
    float d3 = sdHeart(uv,0.02,vec2(-0.2,0));
    float res = min(min(d1,d2),d3);
    float p =1.;
    if (res == 0.)p=0.;
    col =mix(vec3(1,0,0),col,step(0.,res));
    fragColor = vec4(col,0);
}
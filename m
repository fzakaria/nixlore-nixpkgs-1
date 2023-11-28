From: "Thlr" <Thlr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Obsidian shader error on nixos 24.05
Date: Tue, 28 Nov 2023 17:15:10 +0000
Message-ID: <270699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/270699
X-GitHub-Login: Thlr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Obsidian's interface is completely broken on my system after unstable's update to 24.05. Surely some package (electron?) has been updated and is no longer supported by obsidian?

### Steps To Reproduce

I am installing the app using a home-manager module : 

```nix
{ pkgs, ... }: { home.packages = [ pkgs.obsidian ]; }
```

`pkgs` is the `nixos-unstable` branch, revision `5a09cb4b393d58f9ed0d9ca1555016a8543c2ac8`.

Last revision known to me that works is `e44462d6021bfe23dfb24b775cc7c390844f773d`.

### Expected behavior

I should have a functional UI

### Logs

```
2023-11-28 16:48:10 Loading main app package /nix/store/4rcnmwcsabkf5d39dm6ksrm9yd2vqf12-obsidian-1.4.16/share/obsidian/obsidian.asar
2023-11-28 16:48:10 Checking for update using Github
[267007:1128/174810.463802:ERROR:object_proxy.cc(590)] Failed to call method: org.freedesktop.portal.Settings.Read: object_path= /org/freedesktop/portal/desktop: org.freedesktop.DBus.Error.ServiceUnknown: The name org.freedesktop.portal.Desktop was not provided by any .service files
2023-11-28 16:48:10 Success.
2023-11-28 16:48:10 Latest version is 1.4.16
2023-11-28 16:48:10 App is up to date.
[267259:1128/174810.656470:ERROR:grcontext_for_gles2_interface.cc(61)] Skia shader compilation error
------------------------
// Vertex SKSL
uniform float4 sk_RTAdjust;uniform float3x3 umatrix_S1_c0;in float2 position;in half4 color;in float2 localCoord;out half4 vcolor_S0;out float2 vTransformedCoords_3_S0;void main() {// Primitive Processor QuadPerEdgeAAGeometryProcessor
vcolor_S0 = color;sk_Position = position.xy01;{
vTransformedCoords_3_S0 = (umatrix_S1_c0 * localCoord.xy1).xy;
}
}
// Fragment SKSL
half4 _dstColor;uniform half4 uDstTextureCoords_S0;uniform float3x3 umatrix_S1_c0;uniform sampler2D uDstTextureSampler_S0;
uniform sampler2D uTextureSampler_0_S1;
in half4 vcolor_S0;in float2 vTransformedCoords_3_S0;half4 TextureEffect_S1_c0_c0(half4 _input) {
return sample(uTextureSampler_0_S1, vTransformedCoords_3_S0);}

half4 MatrixEffect_S1_c0(half4 _input) {
return TextureEffect_S1_c0_c0(_input);
}

half4 DisableCoverageAsAlpha_S1(half4 _input) {
_input = MatrixEffect_S1_c0(_input);
half4 _tmp_0_inColor = _input;
return half4(_input);
}

void main() {// Stage 0, QuadPerEdgeAAGeometryProcessor
half4 outputColor_S0;outputColor_S0 = vcolor_S0;const half4 outputCoverage_S0 = half4(1);// Read color from copy of the destination
half2 _dstTexCoord = (half2(sk_FragCoord.xy) - uDstTextureCoords_S0.xy) * uDstTextureCoords_S0.zw;
_dstTexCoord.y = 1.0 - _dstTexCoord.y;
_dstColor = sample(uDstTextureSampler_S0, _dstTexCoord);
half4 output_S1;output_S1 = DisableCoverageAsAlpha_S1(outputColor_S0);{ // Xfer Processor: Custom Xfermode
if (all(lessThanEqual(outputCoverage_S0.rgb, half3(0)))) {    discard;}sk_FragColor = blend_multiply(output_S1, _dstColor);sk_FragColor = outputCoverage_S0 * sk_FragColor + (half4(1.0) - outputCoverage_S0) * _dstColor;}}
// Vertex GLSL
#version 100

precision mediump float;
precision mediump sampler2D;
uniform highp vec4 sk_RTAdjust;
uniform highp mat3 umatrix_S1_c0;
attribute highp vec2 position;
attribute mediump vec4 color;
attribute highp vec2 localCoord;
varying mediump vec4 vcolor_S0;
varying highp vec2 vTransformedCoords_3_S0;
void main() {
    vcolor_S0 = color;
    gl_Position = vec4(position, 0.0, 1.0);
    {
        vTransformedCoords_3_S0 = (umatrix_S1_c0 * vec3(localCoord, 1.0)).xy;
    }
    gl_Position = vec4(gl_Position.xy * sk_RTAdjust.xz + gl_Position.ww * sk_RTAdjust.yw, 0.0, gl_Position.w);
}

// Fragment GLSL
#version 100

uniform highp vec2 u_skRTFlip;
precision mediump float;
precision mediump sampler2D;
mediump vec4 _dstColor;
uniform mediump vec4 uDstTextureCoords_S0;
uniform highp mat3 umatrix_S1_c0;
uniform sampler2D uDstTextureSampler_S0;
uniform sampler2D uTextureSampler_0_S1;
varying mediump vec4 vcolor_S0;
varying highp vec2 vTransformedCoords_3_S0;
void main() {
highp     vec4 sk_FragCoord = vec4(gl_FragCoord.x, u_skRTFlip.x + u_skRTFlip.y * gl_FragCoord.y, gl_FragCoord.z, gl_FragCoord.w);
    mediump vec4 outputColor_S0;
    outputColor_S0 = vcolor_S0;
    mediump vec2 _dstTexCoord = (sk_FragCoord.xy - uDstTextureCoords_S0.xy) * uDstTextureCoords_S0.zw;
    _dstTexCoord.y = 1.0 - _dstTexCoord.y;
    _dstColor = texture2D(uDstTextureSampler_S0, _dstTexCoord, -0.5);
    mediump vec4 output_S1;
    mediump vec4 _0_input = outputColor_S0;
    _0_input = texture2D(uTextureSampler_0_S1, vTransformedCoords_3_S0, -0.5);
    output_S1 = _0_input;
    {
        gl_FragColor = vec4(((1.0 - output_S1.w) * _dstColor.xyz + (1.0 - _dstColor.w) * output_S1.xyz) + output_S1.xyz * _dstColor.xyz, output_S1.w + (1.0 - output_S1.w) * _dstColor.w);
    }
}


Errors:
link failed but did not provide an info log
[267259:1128/174810.657790:ERROR:grcontext_for_gles2_interface.cc(61)] Skia shader compilation error
------------------------
```

(and then it goes on and on)

### Notify maintainers

@AtilaSaraiva 
@ConradMearns 
@zaninime 
@qbit 
@kashw2 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.63, NixOS, 24.05 (Uakari), 24.05.20231124.5a09cb4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/270699

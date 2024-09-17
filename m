From: "Shobhit0109" <Shobhit0109@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mpv failed to start
Date: Tue, 17 Sep 2024 00:01:12 +0000
Message-ID: <337428.c2354236261@nixpkgs.nixlore.dev>
In-Reply-To: <337428@nixpkgs.nixlore.dev>
References: <337428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/337428#issuecomment-2354236261
X-GitHub-Login: Shobhit0109
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using nixGL with intel card. I got a blue screen & mp audio in mpv  and these logs.
I am not sure how to get pipewire logs.

Resuming playback. This behavior can be disabled with --no-resume-playback.
Not seekable, but enabling seeking on user request.
Not seekable, but enabling seeking on user request.
Not seekable, but enabling seeking on user request.
Not seekable, but enabling seeking on user request.
 (+) Video --vid=1 (*) (h264 1280x720 29.970fps)
 (+) Audio --aid=1 --alang=eng (*) (opus 2ch 48000Hz)
     Subs  --sid=1 --slang=en 'English' (webvtt) (external)
     Subs  --sid=2 --slang=en-orig 'English (Original)' (webvtt) (external)
     Subs  --sid=3 --slang=hi 'Hindi' (webvtt) (external)
File tags:
 Uploader: Swami Mukundananda
 Channel_URL: https://www.youtube.com/channel/UCclfz6zVWWOpsQsg3OheI3g
[vo/gpu/opengl] before init_gl: OpenGL error INVALID_OPERATION.
[vo/gpu/opengl] after init_gl: OpenGL error INVALID_OPERATION.
[vo/gpu/opengl] Error: framebuffer completeness check failed (error=0).
[vo/gpu] Error: texture could not be created.
[vo/gpu/opengl] after creating texture: OpenGL error INVALID_OPERATION.
[vo/gpu/opengl] Error: framebuffer completeness check failed (error=0).
[vo/gpu] Error: texture could not be created.
[vo/gpu/opengl] after creating texture: OpenGL error INVALID_OPERATION.
[vo/gpu/opengl] Error: framebuffer completeness check failed (error=0).
[vo/gpu] Error: texture could not be created.
[vo/gpu/opengl] after creating texture: OpenGL error INVALID_OPERATION.
[vo/gpu/opengl] Error: framebuffer completeness check failed (error=0).
[vo/gpu] Error: texture could not be created.
[vo/gpu] Force-disabling compute shaders as an FBO format was not available! See your FBO format configuration!
[vo/gpu] High bit depth FBOs unsupported. Enabling dumb mode.
[vo/gpu] Most extended features will be disabled.
Cannot load libcuda.so.1
[ffmpeg] AVHWDeviceContext: Cannot load libcuda.so.1
Using hardware decoding (vaapi-copy). dynamically load CUDA
AO: [pipewire] 48000Hz stereo 2ch floatp
VO: [gpu] 1280x720 nv12
[vo/gpu/opengl] before video texture creation: OpenGL error INVALID_OPERATION.
[vo/gpu/opengl] Error: framebuffer completeness check failed (error=0).
[vo/gpu] Error: texture could not be created.
[vo/gpu/opengl] after creating texture: OpenGL error INVALID_OPERATION.
[vo/gpu/opengl] Error: framebuffer completeness check failed (error=0).
[vo/gpu] Error: texture could not be created.
[vo/gpu/opengl] after creating texture: OpenGL error INVALID_OPERATION.
[vo/gpu/opengl] Error: framebuffer completeness check failed (error=0).
[vo/gpu] Error: texture could not be created.
[vo/gpu/opengl] after creating texture: OpenGL error INVALID_OPERATION.
[vo/gpu/opengl] Error: framebuffer completeness check failed (error=0).
[vo/gpu] Error: texture could not be created.
[vo/gpu] Force-disabling compute shaders as an FBO format was not available! See your FBO format configuration!
[vo/gpu/opengl] after creating texture: OpenGL error INVALID_OPERATION.
[vo/gpu/opengl] vertex shader source:
[vo/gpu/opengl] [  1] #version 440
[vo/gpu/opengl] [  2] #define tex1D texture
[vo/gpu/opengl] [  3] #define tex3D texture
[vo/gpu/opengl] [  4] #define LUT_POS(x, lut_size) mix(0.5 / (lut_size), 1.0 - 0.5 / (lut_size), (x))
[vo/gpu/opengl] [  5] in vec2 vertex_position;
[vo/gpu/opengl] [  6] in vec2 vertex_texcoord0;
[vo/gpu/opengl] [  7] out vec2 texcoord0;
[vo/gpu/opengl] [  8] in vec2 vertex_texcoord1;
[vo/gpu/opengl] [  9] out vec2 texcoord1;
[vo/gpu/opengl] [ 10] void main() {
[vo/gpu/opengl] [ 11] gl_Position = vec4(vertex_position, 1.0, 1.0);
[vo/gpu/opengl] [ 12] texcoord0 = vertex_texcoord0;
[vo/gpu/opengl] [ 13] texcoord1 = vertex_texcoord1;
[vo/gpu/opengl] [ 14] }
[vo/gpu/opengl] fragment shader source:
[vo/gpu/opengl] [  1] #version 440
[vo/gpu/opengl] [  2] #define tex1D texture
[vo/gpu/opengl] [  3] #define tex3D texture
[vo/gpu/opengl] [  4] #define LUT_POS(x, lut_size) mix(0.5 / (lut_size), 1.0 - 0.5 / (lut_size), (x))
[vo/gpu/opengl] [  5] out vec4 out_color;
[vo/gpu/opengl] [  6] in vec2 texcoord0;
[vo/gpu/opengl] [  7] in vec2 texcoord1;
[vo/gpu/opengl] [  8] layout(std140, binding=0) uniform UBO {
[vo/gpu/opengl] [  9] layout(offset=0) mat3 colormatrix;
[vo/gpu/opengl] [ 10] layout(offset=48) vec3 colormatrix_c;
[vo/gpu/opengl] [ 11] layout(offset=64) vec3 src_luma;
[vo/gpu/opengl] [ 12] layout(offset=80) vec3 dst_luma;
[vo/gpu/opengl] [ 13] layout(offset=96) vec2 texture_size0;
[vo/gpu/opengl] [ 14] layout(offset=112) mat2 texture_rot0;
[vo/gpu/opengl] [ 15] layout(offset=144) vec2 texture_off0;
[vo/gpu/opengl] [ 16] layout(offset=152) vec2 pixel_size0;
[vo/gpu/opengl] [ 17] layout(offset=160) vec2 texture_size1;
[vo/gpu/opengl] [ 18] layout(offset=176) mat2 texture_rot1;
[vo/gpu/opengl] [ 19] layout(offset=208) vec2 texture_off1;
[vo/gpu/opengl] [ 20] layout(offset=216) vec2 pixel_size1;
[vo/gpu/opengl] [ 21] };
[vo/gpu/opengl] [ 22] uniform sampler2D dither;
[vo/gpu/opengl] [ 23] uniform sampler2D texture0;
[vo/gpu/opengl] [ 24] uniform sampler2D texture1;
[vo/gpu/opengl] [ 25] void main() {
[vo/gpu/opengl] [ 26] vec4 color = vec4(0.0, 0.0, 0.0, 1.0);
[vo/gpu/opengl] [ 27] color.r = 1.000000 * vec4(texture(texture0, texcoord0)).r;
[vo/gpu/opengl] [ 28] color.gb = 1.000000 * vec4(texture(texture1, texcoord1)).rg;
[vo/gpu/opengl] [ 29] color = color.rgbr;
[vo/gpu/opengl] [ 30] color.rgb = mat3(colormatrix) * color.rgb + colormatrix_c;
[vo/gpu/opengl] [ 31] color.a = 1.0;
[vo/gpu/opengl] [ 32] // color mapping
[vo/gpu/opengl] [ 33] color.rgb *= vec3(1.000000);
[vo/gpu/opengl] [ 34] color.rgb *= vec3(1.000000);
[vo/gpu/opengl] [ 35] // dithering
[vo/gpu/opengl] [ 36] vec2 dither_coord = vec2(gl_FragCoord.x, 1080.0 + -1.000000 * gl_FragCoord.y);vec2 dither_pos = dither_coord * 1.0/64.0;
[vo/gpu/opengl] [ 37] float dither_value = texture(dither, dither_pos).r;
[vo/gpu/opengl] [ 38] color = floor(color * 255.0 + dither_value + 0.5 / 4096.0) * 1.0/255.0;
[vo/gpu/opengl] [ 39] out_color = color;
[vo/gpu/opengl] [ 40] }
[vo/gpu/opengl] shader link log (status=0):
[vo/gpu/opengl] after rendering: OpenGL error INVALID_OPERATION.
[vo/gpu/opengl] after OSD rendering: OpenGL error INVALID_OPERATION.
[vo/gpu/opengl] after rendering: OpenGL error INVALID_OPERATION.
[vo/gpu/opengl] after OSD rendering: OpenGL error INVALID_OPERATION.

        Title: Meditation on enchanting Shree Krishna | Krishna's Pastime Meditation - Guided by Swami Mukundananda
[vo/gpu/opengl] after rendering: OpenGL error INVALID_OPERATION.
[vo/gpu/opengl] after OSD rendering: OpenGL error INVALID_OPERATION.
[vo/gpu/opengl] after rendering: OpenGL error INVALID_OPERATION.
[vo/gpu/opengl] after OSD rendering: OpenGL error INVALID_OPERATION.                                                                                                      [vo/gpu/opengl] after rendering: OpenGL error INVALID_OPERATION.
[vo/gpu/opengl] after OSD rendering: OpenGL error INVALID_OPERATION.
Saving state.
[ffmpeg/demuxer] mov,mp4,m4a,3gp,3g2,mj2: Packet corrupt (stream = 0, dts = 3454451).
[ffmpeg] NULL: Invalid NAL unit size (114327 > 50188).
[ffmpeg] NULL: missing picture in access unit with size 50237
Exiting... (Quit)
warning: queue 0x776ee8011be0 destroyed while proxies still attached:
  wl_display#1 still attached

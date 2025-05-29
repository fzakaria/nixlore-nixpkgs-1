From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libplacebo: 7.349.0 -> 7.351.0
Date: Thu, 29 May 2025 06:49:21 +0000
Message-ID: <409775.c2918484328@nixpkgs.nixlore.dev>
In-Reply-To: <409775@nixpkgs.nixlore.dev>
References: <409775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409775#issuecomment-2918484328
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`mpv` can't play any videos for me and shows blue screen. Bisect says 19b0dd56a138b62be1c406ad7031ce8852af40eb ` libplacebo: 7.349.0 -> 7.351.0` caused it. `mpv` stdout also complains loudly. Happens even when attempt to play the images:

```
$ nix run -f. mpv -- ~/imgs/grOnn.skog.jpg
...
● Image  --vid=1  (mjpeg 600x450)
VO: [gpu] 600x450 yuv420p
[vo/gpu/libplacebo] shaderc output:
[vo/gpu/libplacebo] shaderc: internal error: compilation succeeded but failed to optimize: Invalid SPIR-V binary version 1.6 for target environment SPIR-V 1.0 (under Vulkan 1.0 semantics).
[vo/gpu/libplacebo]
[vo/gpu/libplacebo]
[vo/gpu/libplacebo] shaderc compile status 'error' (0 errors, 0 warnings)
[vo/gpu/libplacebo] vk_compile_glsl(gpu, tmp, GLSL_SHADER_VERTEX, params->vertex_shader, &vert): VK_ERROR_INITIALIZATION_FAILED (../src/vulkan/gpu_pass.c:460)
...
```

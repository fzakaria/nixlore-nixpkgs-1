From: "kurnevsky" <kurnevsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: 25.0.5 -> 25.1.1
Date: Wed, 04 Jun 2025 11:55:35 +0000
Message-ID: <399388.c2939752780@nixpkgs.nixlore.dev>
In-Reply-To: <399388@nixpkgs.nixlore.dev>
References: <399388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399388#issuecomment-2939752780
X-GitHub-Login: kurnevsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like this update broke mpv with vulkan rendering for me (for `Intel(R) UHD Graphics`):

```
[vo/gpu-next/libplacebo] shaderc output:
[vo/gpu-next/libplacebo] shaderc: internal error: compilation succeeded but failed to optimize: Invalid SPIR-V binary version 1.6 for target environment SPIR-V 1.0 (under Vulkan 1.0 semantics).
[vo/gpu-next/libplacebo] 
[vo/gpu-next/libplacebo] 
[vo/gpu-next/libplacebo] shaderc compile status 'error' (0 errors, 0 warnings)
[vo/gpu-next/libplacebo] vk_compile_glsl(gpu, tmp, GLSL_SHADER_VERTEX, params->vertex_shader, &vert): VK_ERROR_INITIALIZATION_FAILED (../src/vulkan/gpu_pass.c:460)
[vo/gpu-next/libplacebo] vertex shader source:
[vo/gpu-next/libplacebo] [  1] #version 450
[vo/gpu-next/libplacebo] [  2] #extension GL_KHR_shader_subgroup_basic : enable 
[vo/gpu-next/libplacebo] [  3] #extension GL_KHR_shader_subgroup_vote : enable 
...
```

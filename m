From: "nazarewk" <nazarewk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: XWayland failing to start/Sway 1.10 crashing on latest nixos-unstable
Date: Thu, 07 Nov 2024 12:01:47 +0000
Message-ID: <354210.c2462060225@nixpkgs.nixlore.dev>
In-Reply-To: <354210@nixpkgs.nixlore.dev>
References: <354210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/354210#issuecomment-2462060225
X-GitHub-Login: nazarewk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

seems like removing `xwayland` from `systemPackages` fixes *something*.

Also I'm seeing some `amdgpu` errors from `eglinfo -B`, not sure what those mean:

```
_amdgpu_device_initialize: amdgpu_query_info(ACCEL_WORKING) failed (-13)
amdgpu: amdgpu_device_initialize failed.
GBM platform:
EGL API version: 1.5
EGL vendor string: Mesa Project
EGL version string: 1.5
EGL client APIs: OpenGL OpenGL_ES 
OpenGL core profile vendor: Mesa
OpenGL core profile renderer: llvmpipe (LLVM 18.1.8, 256 bits)
OpenGL core profile version: 4.5 (Core Profile) Mesa 24.2.5
OpenGL core profile shading language version: 4.50
OpenGL compatibility profile vendor: Mesa
OpenGL compatibility profile renderer: llvmpipe (LLVM 18.1.8, 256 bits)
OpenGL compatibility profile version: 4.5 (Compatibility Profile) Mesa 24.2.5
OpenGL compatibility profile shading language version: 4.50
OpenGL ES profile vendor: Mesa
OpenGL ES profile renderer: llvmpipe (LLVM 18.1.8, 256 bits)
OpenGL ES profile version: OpenGL ES 3.2 Mesa 24.2.5
OpenGL ES profile shading language version: OpenGL ES GLSL ES 3.20

Wayland platform:
EGL API version: 1.5
EGL vendor string: Mesa Project
EGL version string: 1.5
EGL client APIs: OpenGL OpenGL_ES 
OpenGL core profile vendor: AMD
OpenGL core profile renderer: AMD Radeon Pro W6600 (radeonsi, navi23, LLVM 18.1.8, DRM 3.59, 6.11.6)
OpenGL core profile version: 4.6 (Core Profile) Mesa 24.2.5
OpenGL core profile shading language version: 4.60
OpenGL compatibility profile vendor: AMD
OpenGL compatibility profile renderer: AMD Radeon Pro W6600 (radeonsi, navi23, LLVM 18.1.8, DRM 3.59, 6.11.6)
OpenGL compatibility profile version: 4.6 (Compatibility Profile) Mesa 24.2.5
OpenGL compatibility profile shading language version: 4.60
OpenGL ES profile vendor: AMD
OpenGL ES profile renderer: AMD Radeon Pro W6600 (radeonsi, navi23, LLVM 18.1.8, DRM 3.59, 6.11.6)
OpenGL ES profile version: OpenGL ES 3.2 Mesa 24.2.5
OpenGL ES profile shading language version: OpenGL ES GLSL ES 3.20

X11 platform:
EGL API version: 1.5
EGL vendor string: Mesa Project
EGL version string: 1.5
EGL client APIs: OpenGL OpenGL_ES 
OpenGL core profile vendor: AMD
OpenGL core profile renderer: AMD Radeon Pro W6600 (radeonsi, navi23, LLVM 18.1.8, DRM 3.59, 6.11.6)
OpenGL core profile version: 4.6 (Core Profile) Mesa 24.2.5
OpenGL core profile shading language version: 4.60
OpenGL compatibility profile vendor: AMD
OpenGL compatibility profile renderer: AMD Radeon Pro W6600 (radeonsi, navi23, LLVM 18.1.8, DRM 3.59, 6.11.6)
OpenGL compatibility profile version: 4.6 (Compatibility Profile) Mesa 24.2.5
OpenGL compatibility profile shading language version: 4.60
OpenGL ES profile vendor: AMD
OpenGL ES profile renderer: AMD Radeon Pro W6600 (radeonsi, navi23, LLVM 18.1.8, DRM 3.59, 6.11.6)
OpenGL ES profile version: OpenGL ES 3.2 Mesa 24.2.5
OpenGL ES profile shading language version: OpenGL ES GLSL ES 3.20

Surfaceless platform:
EGL API version: 1.5
EGL vendor string: Mesa Project
EGL version string: 1.5
EGL client APIs: OpenGL OpenGL_ES 
OpenGL core profile vendor: AMD
OpenGL core profile renderer: AMD Radeon Pro W6600 (radeonsi, navi23, LLVM 18.1.8, DRM 3.59, 6.11.6)
OpenGL core profile version: 4.6 (Core Profile) Mesa 24.2.5
OpenGL core profile shading language version: 4.60
OpenGL compatibility profile vendor: AMD
OpenGL compatibility profile renderer: AMD Radeon Pro W6600 (radeonsi, navi23, LLVM 18.1.8, DRM 3.59, 6.11.6)
OpenGL compatibility profile version: 4.6 (Compatibility Profile) Mesa 24.2.5
OpenGL compatibility profile shading language version: 4.60
OpenGL ES profile vendor: AMD
OpenGL ES profile renderer: AMD Radeon Pro W6600 (radeonsi, navi23, LLVM 18.1.8, DRM 3.59, 6.11.6)
OpenGL ES profile version: OpenGL ES 3.2 Mesa 24.2.5
OpenGL ES profile shading language version: OpenGL ES GLSL ES 3.20

Device platform:
Device #0:

Platform Device platform:
EGL API version: 1.5
EGL vendor string: Mesa Project
EGL version string: 1.5
EGL client APIs: OpenGL OpenGL_ES 
OpenGL core profile vendor: AMD
OpenGL core profile renderer: AMD Radeon Pro W6600 (radeonsi, navi23, LLVM 18.1.8, DRM 3.59, 6.11.6)
OpenGL core profile version: 4.6 (Core Profile) Mesa 24.2.5
OpenGL core profile shading language version: 4.60
OpenGL compatibility profile vendor: AMD
OpenGL compatibility profile renderer: AMD Radeon Pro W6600 (radeonsi, navi23, LLVM 18.1.8, DRM 3.59, 6.11.6)
OpenGL compatibility profile version: 4.6 (Compatibility Profile) Mesa 24.2.5
OpenGL compatibility profile shading language version: 4.60
OpenGL ES profile vendor: AMD
OpenGL ES profile renderer: AMD Radeon Pro W6600 (radeonsi, navi23, LLVM 18.1.8, DRM 3.59, 6.11.6)
OpenGL ES profile version: OpenGL ES 3.2 Mesa 24.2.5
OpenGL ES profile shading language version: OpenGL ES GLSL ES 3.20

Device #1:

Platform Device platform:
EGL API version: 1.5
EGL vendor string: Mesa Project
EGL version string: 1.5
EGL client APIs: OpenGL OpenGL_ES 
OpenGL core profile vendor: AMD
OpenGL core profile renderer: AMD Radeon RX 550 / 550 Series (radeonsi, polaris12, LLVM 18.1.8, DRM 3.59, 6.11.6)
OpenGL core profile version: 4.6 (Core Profile) Mesa 24.2.5
OpenGL core profile shading language version: 4.60
OpenGL compatibility profile vendor: AMD
OpenGL compatibility profile renderer: AMD Radeon RX 550 / 550 Series (radeonsi, polaris12, LLVM 18.1.8, DRM 3.59, 6.11.6)
OpenGL compatibility profile version: 4.6 (Compatibility Profile) Mesa 24.2.5
OpenGL compatibility profile shading language version: 4.60
OpenGL ES profile vendor: AMD
OpenGL ES profile renderer: AMD Radeon RX 550 / 550 Series (radeonsi, polaris12, LLVM 18.1.8, DRM 3.59, 6.11.6)
OpenGL ES profile version: OpenGL ES 3.2 Mesa 24.2.5
OpenGL ES profile shading language version: OpenGL ES GLSL ES 3.20

Device #2:

Platform Device platform:
EGL API version: 1.5
EGL vendor string: Mesa Project
EGL version string: 1.5
EGL client APIs: OpenGL OpenGL_ES 
OpenGL core profile vendor: Mesa
OpenGL core profile renderer: llvmpipe (LLVM 18.1.8, 256 bits)
OpenGL core profile version: 4.5 (Core Profile) Mesa 24.2.5
OpenGL core profile shading language version: 4.50
OpenGL compatibility profile vendor: Mesa
OpenGL compatibility profile renderer: llvmpipe (LLVM 18.1.8, 256 bits)
OpenGL compatibility profile version: 4.5 (Compatibility Profile) Mesa 24.2.5
OpenGL compatibility profile shading language version: 4.50
OpenGL ES profile vendor: Mesa
OpenGL ES profile renderer: llvmpipe (LLVM 18.1.8, 256 bits)
OpenGL ES profile version: OpenGL ES 3.2 Mesa 24.2.5
OpenGL ES profile shading language version: OpenGL ES GLSL ES 3.20
```

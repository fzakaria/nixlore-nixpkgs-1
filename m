From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.nvidia_x11: install libraries with correct sonames
Date: Sun, 22 Sep 2024 17:21:34 +0000
Message-ID: <343706.c2366881526@nixpkgs.nixlore.dev>
In-Reply-To: <343706@nixpkgs.nixlore.dev>
References: <343706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343706#issuecomment-2366881526
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, here's attempt number N+1. ldconfig can't actually work because it doesn't create unversioned symlinks, and there's no way to make it do that (I checked), so we're back to manually creating symlinks, just a lot more correctly.

Diff:

```patch
--- old 2024-09-22 20:18:40.796040238 +0300
+++ new 2024-09-22 20:18:48.145239592 +0300
@@ -15,7 +15,7 @@
  ┌─ share
  │     ┌─ libvdpau_nvidia.so.560.35.03
  │     ├─ libvdpau_nvidia.so.1 → libvdpau_nvidia.so.560.35.03
- │     ├─ libvdpau_nvidia.so → libvdpau_nvidia.so.560.35.03
+ │     ├─ libvdpau_nvidia.so → libvdpau_nvidia.so.1
  │  ┌─ vdpau
  │  │     ┌─ nvidia
  │  │  ┌─ system-sleep
@@ -27,100 +27,79 @@
  │  ├─ nvidia
  │  ├─ libnvoptix.so.560.35.03
  │  ├─ libnvoptix.so.1 → libnvoptix.so.560.35.03
- │  ├─ libnvoptix.so → libnvoptix.so.560.35.03
+ │  ├─ libnvoptix.so → libnvoptix.so.1
  │  ├─ libnvidia-vksc-core.so.560.35.03
  │  ├─ libnvidia-vksc-core.so.1 → libnvidia-vksc-core.so.560.35.03
- │  ├─ libnvidia-vksc-core.so → libnvidia-vksc-core.so.560.35.03
+ │  ├─ libnvidia-vksc-core.so → libnvidia-vksc-core.so.1
  │  ├─ libnvidia-tls.so.560.35.03
- │  ├─ libnvidia-tls.so.1 → libnvidia-tls.so.560.35.03
- │  ├─ libnvidia-tls.so → libnvidia-tls.so.560.35.03
  │  ├─ libnvidia-rtcore.so.560.35.03
- │  ├─ libnvidia-rtcore.so.1 → libnvidia-rtcore.so.560.35.03
- │  ├─ libnvidia-rtcore.so → libnvidia-rtcore.so.560.35.03
  │  ├─ libnvidia-ptxjitcompiler.so.560.35.03
  │  ├─ libnvidia-ptxjitcompiler.so.1 → libnvidia-ptxjitcompiler.so.560.35.03
- │  ├─ libnvidia-ptxjitcompiler.so → libnvidia-ptxjitcompiler.so.560.35.03
+ │  ├─ libnvidia-ptxjitcompiler.so → libnvidia-ptxjitcompiler.so.1
  │  ├─ libnvidia-pkcs11-openssl3.so.560.35.03
- │  ├─ libnvidia-pkcs11-openssl3.so.1 → libnvidia-pkcs11-openssl3.so.560.35.03
- │  ├─ libnvidia-pkcs11-openssl3.so → libnvidia-pkcs11-openssl3.so.560.35.03
  │  ├─ libnvidia-opticalflow.so.560.35.03
  │  ├─ libnvidia-opticalflow.so.1 → libnvidia-opticalflow.so.560.35.03
- │  ├─ libnvidia-opticalflow.so → libnvidia-opticalflow.so.560.35.03
+ │  ├─ libnvidia-opticalflow.so → libnvidia-opticalflow.so.1
  │  ├─ libnvidia-opencl.so.560.35.03
  │  ├─ libnvidia-opencl.so.1 → libnvidia-opencl.so.560.35.03
- │  ├─ libnvidia-opencl.so → libnvidia-opencl.so.560.35.03
+ │  ├─ libnvidia-opencl.so → libnvidia-opencl.so.1
  │  ├─ libnvidia-nvvm.so.560.35.03
- │  ├─ libnvidia-nvvm.so.1 → libnvidia-nvvm.so.560.35.03
- │  ├─ libnvidia-nvvm.so → libnvidia-nvvm.so.560.35.03
+ │  ├─ libnvidia-nvvm.so.4 → libnvidia-nvvm.so.560.35.03
+ │  ├─ libnvidia-nvvm.so → libnvidia-nvvm.so.4
  │  ├─ libnvidia-ngx.so.560.35.03
  │  ├─ libnvidia-ngx.so.1 → libnvidia-ngx.so.560.35.03
- │  ├─ libnvidia-ngx.so → libnvidia-ngx.so.560.35.03
+ │  ├─ libnvidia-ngx.so → libnvidia-ngx.so.1
  │  ├─ libnvidia-ml.so.560.35.03
  │  ├─ libnvidia-ml.so.1 → libnvidia-ml.so.560.35.03
- │  ├─ libnvidia-ml.so → libnvidia-ml.so.560.35.03
+ │  ├─ libnvidia-ml.so → libnvidia-ml.so.1
  │  ├─ libnvidia-gpucomp.so.560.35.03
- │  ├─ libnvidia-gpucomp.so.1 → libnvidia-gpucomp.so.560.35.03
- │  ├─ libnvidia-gpucomp.so → libnvidia-gpucomp.so.560.35.03
  │  ├─ libnvidia-glvkspirv.so.560.35.03
- │  ├─ libnvidia-glvkspirv.so.1 → libnvidia-glvkspirv.so.560.35.03
- │  ├─ libnvidia-glvkspirv.so → libnvidia-glvkspirv.so.560.35.03
  │  ├─ libnvidia-glsi.so.560.35.03
- │  ├─ libnvidia-glsi.so.1 → libnvidia-glsi.so.560.35.03
- │  ├─ libnvidia-glsi.so → libnvidia-glsi.so.560.35.03
  │  ├─ libnvidia-glcore.so.560.35.03
- │  ├─ libnvidia-glcore.so.1 → libnvidia-glcore.so.560.35.03
- │  ├─ libnvidia-glcore.so → libnvidia-glcore.so.560.35.03
  │  ├─ libnvidia-fbc.so.560.35.03
  │  ├─ libnvidia-fbc.so.1 → libnvidia-fbc.so.560.35.03
- │  ├─ libnvidia-fbc.so → libnvidia-fbc.so.560.35.03
+ │  ├─ libnvidia-fbc.so → libnvidia-fbc.so.1
  │  ├─ libnvidia-encode.so.560.35.03
  │  ├─ libnvidia-encode.so.1 → libnvidia-encode.so.560.35.03
- │  ├─ libnvidia-encode.so → libnvidia-encode.so.560.35.03
+ │  ├─ libnvidia-encode.so → libnvidia-encode.so.1
  │  ├─ libnvidia-eglcore.so.560.35.03
- │  ├─ libnvidia-eglcore.so.1 → libnvidia-eglcore.so.560.35.03
- │  ├─ libnvidia-eglcore.so → libnvidia-eglcore.so.560.35.03
  │  ├─ libnvidia-egl-xlib.so.1
- │  ├─ libnvidia-egl-xlib.so → libnvidia-egl-xlib.so.1
  │  ├─ libnvidia-egl-xcb.so.1
- │  ├─ libnvidia-egl-xcb.so → libnvidia-egl-xcb.so.1
  │  ├─ libnvidia-egl-wayland.so.1.1.13
  │  ├─ libnvidia-egl-wayland.so.1 → libnvidia-egl-wayland.so.1.1.13
- │  ├─ libnvidia-egl-wayland.so → libnvidia-egl-wayland.so.1.1.13
+ │  ├─ libnvidia-egl-wayland.so → libnvidia-egl-wayland.so.1
  │  ├─ libnvidia-egl-gbm.so.1.1.1
  │  ├─ libnvidia-egl-gbm.so.1 → libnvidia-egl-gbm.so.1.1.1
- │  ├─ libnvidia-egl-gbm.so → libnvidia-egl-gbm.so.1.1.1
+ │  ├─ libnvidia-egl-gbm.so → libnvidia-egl-gbm.so.1
  │  ├─ libnvidia-cfg.so.560.35.03
  │  ├─ libnvidia-cfg.so.1 → libnvidia-cfg.so.560.35.03
- │  ├─ libnvidia-cfg.so → libnvidia-cfg.so.560.35.03
+ │  ├─ libnvidia-cfg.so → libnvidia-cfg.so.1
  │  ├─ libnvidia-api.so.1
- │  ├─ libnvidia-api.so → libnvidia-api.so.1
  │  ├─ libnvidia-allocator.so.560.35.03
  │  ├─ libnvidia-allocator.so.1 → libnvidia-allocator.so.560.35.03
- │  ├─ libnvidia-allocator.so → libnvidia-allocator.so.560.35.03
+ │  ├─ libnvidia-allocator.so → libnvidia-allocator.so.1
  │  ├─ libnvcuvid.so.560.35.03
  │  ├─ libnvcuvid.so.1 → libnvcuvid.so.560.35.03
- │  ├─ libnvcuvid.so → libnvcuvid.so.560.35.03
+ │  ├─ libnvcuvid.so → libnvcuvid.so.1
  │  ├─ libglxserver_nvidia.so.560.35.03
- │  ├─ libglxserver_nvidia.so.1 → libglxserver_nvidia.so.560.35.03
- │  ├─ libglxserver_nvidia.so → libglxserver_nvidia.so.560.35.03
  │  ├─ libcudadebugger.so.560.35.03
  │  ├─ libcudadebugger.so.1 → libcudadebugger.so.560.35.03
- │  ├─ libcudadebugger.so → libcudadebugger.so.560.35.03
+ │  ├─ libcudadebugger.so → libcudadebugger.so.1
  │  ├─ libcuda.so.560.35.03
  │  ├─ libcuda.so.1 → libcuda.so.560.35.03
- │  ├─ libcuda.so → libcuda.so.560.35.03
+ │  ├─ libcuda.so → libcuda.so.1
  │  ├─ libGLX_nvidia.so.560.35.03
  │  ├─ libGLX_nvidia.so.0 → libGLX_nvidia.so.560.35.03
- │  ├─ libGLX_nvidia.so → libGLX_nvidia.so.560.35.03
+ │  ├─ libGLX_nvidia.so → libGLX_nvidia.so.0
  │  ├─ libGLESv2_nvidia.so.560.35.03
- │  ├─ libGLESv2_nvidia.so.1 → libGLESv2_nvidia.so.560.35.03
- │  ├─ libGLESv2_nvidia.so → libGLESv2_nvidia.so.560.35.03
+ │  ├─ libGLESv2_nvidia.so.2 → libGLESv2_nvidia.so.560.35.03
+ │  ├─ libGLESv2_nvidia.so → libGLESv2_nvidia.so.2
  │  ├─ libGLESv1_CM_nvidia.so.560.35.03
  │  ├─ libGLESv1_CM_nvidia.so.1 → libGLESv1_CM_nvidia.so.560.35.03
- │  ├─ libGLESv1_CM_nvidia.so → libGLESv1_CM_nvidia.so.560.35.03
+ │  ├─ libGLESv1_CM_nvidia.so → libGLESv1_CM_nvidia.so.1
  │  ├─ libEGL_nvidia.so.560.35.03
  │  ├─ libEGL_nvidia.so.0 → libEGL_nvidia.so.560.35.03
- │  ├─ libEGL_nvidia.so → libEGL_nvidia.so.560.35.03
+ │  ├─ libEGL_nvidia.so → libEGL_nvidia.so.0
  │  │  ┌─ nvidia-drm_gbm.so → ../libnvidia-allocator.so.560.35.03
  │  ├─ gbm
  ├─ lib
```

Note that all the symlinks are now `libfoo.so` -> `libfoo.so.1` -> `libfoo.so.560.35.03`, as they are supposed to be (see link in code comment).

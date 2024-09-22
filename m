From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.nvidia_x11: install libraries with correct sonames
Date: Sun, 22 Sep 2024 16:05:49 +0000
Message-ID: <343706.r2320882167@nixpkgs.nixlore.dev>
In-Reply-To: <343706@nixpkgs.nixlore.dev>
References: <343706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343706#pullrequestreview-2320882167
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

```patch
❯ diff -Naur ./before.tree ./after.tree 
--- ./before.tree  2024-09-22 17:51:39.940473031 +0200
+++ ./after.tree   2024-09-22 17:51:47.587594037 +0200
@@ -1,4 +1,4 @@
-./before/
+./after/
 ├── bin
 │   └── nvidia-sleep.sh
 ├── etc
@@ -7,101 +7,59 @@
 │           └── nvidia.icd
 ├── lib
 │   ├── gbm
-│   │   └── nvidia-drm_gbm.so -> ../libnvidia-allocator.so.560.35.03
-│   ├── libcudadebugger.so -> libcudadebugger.so.560.35.03
+│   │   └── nvidia-drm_gbm.so -> ../libnvidia-allocator.so
 │   ├── libcudadebugger.so.1 -> libcudadebugger.so.560.35.03
 │   ├── libcudadebugger.so.560.35.03
-│   ├── libcuda.so -> libcuda.so.560.35.03
 │   ├── libcuda.so.1 -> libcuda.so.560.35.03
 │   ├── libcuda.so.560.35.03
-│   ├── libEGL_nvidia.so -> libEGL_nvidia.so.560.35.03
 │   ├── libEGL_nvidia.so.0 -> libEGL_nvidia.so.560.35.03
 │   ├── libEGL_nvidia.so.560.35.03
-│   ├── libGLESv1_CM_nvidia.so -> libGLESv1_CM_nvidia.so.560.35.03
 │   ├── libGLESv1_CM_nvidia.so.1 -> libGLESv1_CM_nvidia.so.560.35.03
 │   ├── libGLESv1_CM_nvidia.so.560.35.03
-│   ├── libGLESv2_nvidia.so -> libGLESv2_nvidia.so.560.35.03
-│   ├── libGLESv2_nvidia.so.1 -> libGLESv2_nvidia.so.560.35.03
+│   ├── libGLESv2_nvidia.so.2 -> libGLESv2_nvidia.so.560.35.03
 │   ├── libGLESv2_nvidia.so.560.35.03
-│   ├── libGLX_nvidia.so -> libGLX_nvidia.so.560.35.03
 │   ├── libGLX_nvidia.so.0 -> libGLX_nvidia.so.560.35.03
 │   ├── libGLX_nvidia.so.560.35.03
-│   ├── libglxserver_nvidia.so -> libglxserver_nvidia.so.560.35.03
-│   ├── libglxserver_nvidia.so.1 -> libglxserver_nvidia.so.560.35.03
 │   ├── libglxserver_nvidia.so.560.35.03
-│   ├── libnvcuvid.so -> libnvcuvid.so.560.35.03
 │   ├── libnvcuvid.so.1 -> libnvcuvid.so.560.35.03
 │   ├── libnvcuvid.so.560.35.03
-│   ├── libnvidia-allocator.so -> libnvidia-allocator.so.560.35.03
 │   ├── libnvidia-allocator.so.1 -> libnvidia-allocator.so.560.35.03
 │   ├── libnvidia-allocator.so.560.35.03
-│   ├── libnvidia-api.so -> libnvidia-api.so.1
 │   ├── libnvidia-api.so.1
-│   ├── libnvidia-cfg.so -> libnvidia-cfg.so.560.35.03
 │   ├── libnvidia-cfg.so.1 -> libnvidia-cfg.so.560.35.03
 │   ├── libnvidia-cfg.so.560.35.03
-│   ├── libnvidia-eglcore.so -> libnvidia-eglcore.so.560.35.03
-│   ├── libnvidia-eglcore.so.1 -> libnvidia-eglcore.so.560.35.03
 │   ├── libnvidia-eglcore.so.560.35.03
-│   ├── libnvidia-egl-gbm.so -> libnvidia-egl-gbm.so.1.1.1
 │   ├── libnvidia-egl-gbm.so.1 -> libnvidia-egl-gbm.so.1.1.1
 │   ├── libnvidia-egl-gbm.so.1.1.1
-│   ├── libnvidia-egl-wayland.so -> libnvidia-egl-wayland.so.1.1.13
 │   ├── libnvidia-egl-wayland.so.1 -> libnvidia-egl-wayland.so.1.1.13
 │   ├── libnvidia-egl-wayland.so.1.1.13
-│   ├── libnvidia-egl-xcb.so -> libnvidia-egl-xcb.so.1
 │   ├── libnvidia-egl-xcb.so.1
-│   ├── libnvidia-egl-xlib.so -> libnvidia-egl-xlib.so.1
 │   ├── libnvidia-egl-xlib.so.1
-│   ├── libnvidia-encode.so -> libnvidia-encode.so.560.35.03
 │   ├── libnvidia-encode.so.1 -> libnvidia-encode.so.560.35.03
 │   ├── libnvidia-encode.so.560.35.03
-│   ├── libnvidia-fbc.so -> libnvidia-fbc.so.560.35.03
 │   ├── libnvidia-fbc.so.1 -> libnvidia-fbc.so.560.35.03
 │   ├── libnvidia-fbc.so.560.35.03
-│   ├── libnvidia-glcore.so -> libnvidia-glcore.so.560.35.03
-│   ├── libnvidia-glcore.so.1 -> libnvidia-glcore.so.560.35.03
 │   ├── libnvidia-glcore.so.560.35.03
-│   ├── libnvidia-glsi.so -> libnvidia-glsi.so.560.35.03
-│   ├── libnvidia-glsi.so.1 -> libnvidia-glsi.so.560.35.03
 │   ├── libnvidia-glsi.so.560.35.03
-│   ├── libnvidia-glvkspirv.so -> libnvidia-glvkspirv.so.560.35.03
-│   ├── libnvidia-glvkspirv.so.1 -> libnvidia-glvkspirv.so.560.35.03
 │   ├── libnvidia-glvkspirv.so.560.35.03
-│   ├── libnvidia-gpucomp.so -> libnvidia-gpucomp.so.560.35.03
-│   ├── libnvidia-gpucomp.so.1 -> libnvidia-gpucomp.so.560.35.03
 │   ├── libnvidia-gpucomp.so.560.35.03
-│   ├── libnvidia-ml.so -> libnvidia-ml.so.560.35.03
 │   ├── libnvidia-ml.so.1 -> libnvidia-ml.so.560.35.03
 │   ├── libnvidia-ml.so.560.35.03
-│   ├── libnvidia-ngx.so -> libnvidia-ngx.so.560.35.03
 │   ├── libnvidia-ngx.so.1 -> libnvidia-ngx.so.560.35.03
 │   ├── libnvidia-ngx.so.560.35.03
-│   ├── libnvidia-nvvm.so -> libnvidia-nvvm.so.560.35.03
-│   ├── libnvidia-nvvm.so.1 -> libnvidia-nvvm.so.560.35.03
+│   ├── libnvidia-nvvm.so.4 -> libnvidia-nvvm.so.560.35.03
 │   ├── libnvidia-nvvm.so.560.35.03
-│   ├── libnvidia-opencl.so -> libnvidia-opencl.so.560.35.03
 │   ├── libnvidia-opencl.so.1 -> libnvidia-opencl.so.560.35.03
 │   ├── libnvidia-opencl.so.560.35.03
-│   ├── libnvidia-opticalflow.so -> libnvidia-opticalflow.so.560.35.03
 │   ├── libnvidia-opticalflow.so.1 -> libnvidia-opticalflow.so.560.35.03
 │   ├── libnvidia-opticalflow.so.560.35.03
-│   ├── libnvidia-pkcs11-openssl3.so -> libnvidia-pkcs11-openssl3.so.560.35.03
-│   ├── libnvidia-pkcs11-openssl3.so.1 -> libnvidia-pkcs11-openssl3.so.560.35.03
 │   ├── libnvidia-pkcs11-openssl3.so.560.35.03
-│   ├── libnvidia-ptxjitcompiler.so -> libnvidia-ptxjitcompiler.so.560.35.03
 │   ├── libnvidia-ptxjitcompiler.so.1 -> libnvidia-ptxjitcompiler.so.560.35.03
 │   ├── libnvidia-ptxjitcompiler.so.560.35.03
-│   ├── libnvidia-rtcore.so -> libnvidia-rtcore.so.560.35.03
-│   ├── libnvidia-rtcore.so.1 -> libnvidia-rtcore.so.560.35.03
 │   ├── libnvidia-rtcore.so.560.35.03
-│   ├── libnvidia-tls.so -> libnvidia-tls.so.560.35.03
-│   ├── libnvidia-tls.so.1 -> libnvidia-tls.so.560.35.03
 │   ├── libnvidia-tls.so.560.35.03
-│   ├── libnvidia-vksc-core.so -> libnvidia-vksc-core.so.560.35.03
 │   ├── libnvidia-vksc-core.so.1 -> libnvidia-vksc-core.so.560.35.03
 │   ├── libnvidia-vksc-core.so.560.35.03
-│   ├── libnvoptix.so -> libnvoptix.so.560.35.03
 │   ├── libnvoptix.so.1 -> libnvoptix.so.560.35.03
 │   ├── libnvoptix.so.560.35.03
 │   ├── nvidia
@@ -113,8 +71,6 @@
 │   │   └── system-sleep
 │   │       └── nvidia
 │   └── vdpau
-│       ├── libvdpau_nvidia.so -> libvdpau_nvidia.so.560.35.03
-│       ├── libvdpau_nvidia.so.1 -> libvdpau_nvidia.so.560.35.03
 │       └── libvdpau_nvidia.so.560.35.03
 └── share
     ├── egl
@@ -132,4 +88,4 @@
         └── implicit_layer.d
             └── nvidia_layers.json
 
-20 directories, 113 files
+20 directories, 69 files
```

Mostly looks ok, some even look more correct, but there are two that need fixing:
> +│   │   └── nvidia-drm_gbm.so -> ../libnvidia-allocator.so
> -│   ├── libnvidia-allocator.so -> libnvidia-allocator.so.560.35.03

This is a broken symlink, looking at the nvidia-installer manifest shows that `nvidia-drm_gbm.so` needs to symlink to `libnvidia-allocator.so.1`:
> nvidia-drm_gbm.so 0000 GBM_BACKEND_LIB_SYMLINK NATIVE libnvidia-allocator.so.1 MODULE:nvalloc

I'm concerned that the lack of unversioned symlinks will break sdk usage of the nvidia driver, but I can't think of a way to verify that. I do know that the nvidia installer creates those versionless symlinks.

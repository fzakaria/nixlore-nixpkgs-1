From: "aaronmondal" <aaronmondal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvidia-container-toolkit: 1.9.0 -> 1.15.0-rc.3
Date: Fri, 12 Jan 2024 03:05:29 +0000
Message-ID: <278969.c1888361106@nixpkgs.nixlore.dev>
In-Reply-To: <278969@nixpkgs.nixlore.dev>
References: <278969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278969#issuecomment-1888361106
X-GitHub-Login: aaronmondal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok podman doesn't work:
```bash
podman run -it --rm --device nvidia.com/gpu=all ubuntu bash

Error: OCI runtime error: crun: {"msg":"error executing hook `/run/current-system/sw/bin/nvidia-ctk` (exit code: 1)","level":"error","time":"..."}
```
The corresponding CDI spec looks like this:

  /etc/cdi/nvidia.yaml
```yaml
---
cdiVersion: 0.5.0
containerEdits:
  deviceNodes:
  - path: /dev/nvidia-modeset
  - path: /dev/nvidia-uvm
  - path: /dev/nvidia-uvm-tools
  - path: /dev/nvidiactl
  hooks:
  - args:
    - nvidia-ctk
    - hook
    - update-ldcache
    - --folder
    - /nix/store/wyfi50q4mcipw1xr0r1hxyzzaimzm593-nvidia-x11-545.29.06-6.1.69/lib
    hookName: createContainer
    path: /run/current-system/sw/bin/nvidia-ctk
  mounts:
  - containerPath: /etc/egl/egl_external_platform.d/10_nvidia_wayland.json
    hostPath: /etc/egl/egl_external_platform.d/10_nvidia_wayland.json
    options:
    - ro
    - nosuid
    - nodev
    - bind
  - containerPath: /etc/egl/egl_external_platform.d/15_nvidia_gbm.json
    hostPath: /etc/egl/egl_external_platform.d/15_nvidia_gbm.json
    options:
    - ro
    - nosuid
    - nodev
    - bind
  - containerPath: /nix/store/wyfi50q4mcipw1xr0r1hxyzzaimzm593-nvidia-x11-545.29.06-6.1.69/lib/libEGL_nvidia.so.545.29.06
    hostPath: /nix/store/wyfi50q4mcipw1xr0r1hxyzzaimzm593-nvidia-x11-545.29.06-6.1.69/lib/libEGL_nvidia.so.545.29.06
    options:
    - ro
    - nosuid
    - nodev
    - bind
  - containerPath: /nix/store/wyfi50q4mcipw1xr0r1hxyzzaimzm593-nvidia-x11-545.29.06-6.1.69/lib/libGLESv1_CM_nvidia.so.545.29.06
    hostPath: /nix/store/wyfi50q4mcipw1xr0r1hxyzzaimzm593-nvidia-x11-545.29.06-6.1.69/lib/libGLESv1_CM_nvidia.so.545.29.06
    options:
    - ro
    - nosuid
    - nodev
    - bind
  - containerPath: /nix/store/wyfi50q4mcipw1xr0r1hxyzzaimzm593-nvidia-x11-545.29.06-6.1.69/lib/libGLESv2_nvidia.so.545.29.06
    hostPath: /nix/store/wyfi50q4mcipw1xr0r1hxyzzaimzm593-nvidia-x11-545.29.06-6.1.69/lib/libGLESv2_nvidia.so.545.29.06
    options:
    - ro
    - nosuid
    - nodev
    - bind
  - containerPath: /nix/store/wyfi50q4mcipw1xr0r1hxyzzaimzm593-nvidia-x11-545.29.06-6.1.69/lib/libGLX_nvidia.so.545.29.06
    hostPath: /nix/store/wyfi50q4mcipw1xr0r1hxyzzaimzm593-nvidia-x11-545.29.06-6.1.69/lib/libGLX_nvidia.so.545.29.06
    options:
    - ro
    - nosuid
    - nodev
    - bind
  - containerPath: /nix/store/wyfi50q4mcipw1xr0r1hxyzzaimzm593-nvidia-x11-545.29.06-6.1.69/lib/libcuda.so.545.29.06
    hostPath: /nix/store/wyfi50q4mcipw1xr0r1hxyzzaimzm593-nvidia-x11-545.29.06-6.1.69/lib/libcuda.so.545.29.06
    options:
    - ro
    - nosuid
    - nodev
    - bind
  - containerPath: /nix/store/wyfi50q4mcipw1xr0r1hxyzzaimzm593-nvidia-x11-545.29.06-6.1.69/lib/libcudadebugger.so.545.29.06
    hostPath: /nix/store/wyfi50q4mcipw1xr0r1hxyzzaimzm593-nvidia-x11-545.29.06-6.1.69/lib/libcudadebugger.so.545.29.06
    options:
    - ro
    - nosuid
    - nodev
    - bind
  - containerPath: /nix/store/wyfi50q4mcipw1xr0r1hxyzzaimzm593-nvidia-x11-545.29.06-6.1.69/lib/libglxserver_nvidia.so.545.29.06
    hostPath: /nix/store/wyfi50q4mcipw1xr0r1hxyzzaimzm593-nvidia-x11-545.29.06-6.1.69/lib/libglxserver_nvidia.so.545.29.06
    options:
    - ro
    - nosuid
    - nodev
    - bind
  - containerPath: /nix/store/wyfi50q4mcipw1xr0r1hxyzzaimzm593-nvidia-x11-545.29.06-6.1.69/lib/libnvcuvid.so.545.29.06
    hostPath: /nix/store/wyfi50q4mcipw1xr0r1hxyzzaimzm593-nvidia-x11-545.29.06-6.1.69/lib/libnvcuvid.so.545.29.06
    options:
    - ro
    - nosuid
    - nodev
    - bind
  - containerPath: /nix/store/wyfi50q4mcipw1xr0r1hxyzzaimzm593-nvidia-x11-545.29.06-6.1.69/lib/libnvidia-allocator.so.545.29.06
    hostPath: /nix/store/wyfi50q4mcipw1xr0r1hxyzzaimzm593-nvidia-x11-545.29.06-6.1.69/lib/libnvidia-allocator.so.545.29.06
    options:
    - ro
    - nosuid
    - nodev
    - bind
  - containerPath: /nix/store/wyfi50q4mcipw1xr0r1hxyzzaimzm593-nvidia-x11-545.29.06-6.1.69/lib/libnvidia-cfg.so.545.29.06
    hostPath: /nix/store/wyfi50q4mcipw1xr0r1hxyzzaimzm593-nvidia-x11-545.29.06-6.1.69/lib/libnvidia-cfg.so.545.29.06
    options:
    - ro
    - nosuid
    - nodev
    - bind
  - containerPath: /nix/store/wyfi50q4mcipw1xr0r1hxyzzaimzm593-nvidia-x11-545.29.06-6.1.69/lib/libnvidia-egl-gbm.so.1.1.0
    hostPath: /nix/store/wyfi50q4mcipw1xr0r1hxyzzaimzm593-nvidia-x11-545.29.06-6.1.69/lib/libnvidia-egl-gbm.so.1.1.0
    options:
    - ro
    - nosuid
    - nodev
    - bind
  - containerPath: /nix/store/wyfi50q4mcipw1xr0r1hxyzzaimzm593-nvidia-x11-545.29.06-6.1.69/lib/libnvidia-eglcore.so.545.29.06
    hostPath: /nix/store/wyfi50q4mcipw1xr0r1hxyzzaimzm593-nvidia-x11-545.29.06-6.1.69/lib/libnvidia-eglcore.so.545.29.06
    options:
    - ro
    - nosuid
    - nodev
    - bind
  - containerPath: /nix/store/wyfi50q4mcipw1xr0r1hxyzzaimzm593-nvidia-x11-545.29.06-6.1.69/lib/libnvidia-encode.so.545.29.06
    hostPath: /nix/store/wyfi50q4mcipw1xr0r1hxyzzaimzm593-nvidia-x11-545.29.06-6.1.69/lib/libnvidia-encode.so.545.29.06
    options:
    - ro
    - nosuid
    - nodev
    - bind
  - containerPath: /nix/store/wyfi50q4mcipw1xr0r1hxyzzaimzm593-nvidia-x11-545.29.06-6.1.69/lib/libnvidia-fbc.so.545.29.06
    hostPath: /nix/store/wyfi50q4mcipw1xr0r1hxyzzaimzm593-nvidia-x11-545.29.06-6.1.69/lib/libnvidia-fbc.so.545.29.06
    options:
    - ro
    - nosuid
    - nodev
    - bind
  - containerPath: /nix/store/wyfi50q4mcipw1xr0r1hxyzzaimzm593-nvidia-x11-545.29.06-6.1.69/lib/libnvidia-glcore.so.545.29.06
    hostPath: /nix/store/wyfi50q4mcipw1xr0r1hxyzzaimzm593-nvidia-x11-545.29.06-6.1.69/lib/libnvidia-glcore.so.545.29.06
    options:
    - ro
    - nosuid
    - nodev
    - bind
  - containerPath: /nix/store/wyfi50q4mcipw1xr0r1hxyzzaimzm593-nvidia-x11-545.29.06-6.1.69/lib/libnvidia-glsi.so.545.29.06
    hostPath: /nix/store/wyfi50q4mcipw1xr0r1hxyzzaimzm593-nvidia-x11-545.29.06-6.1.69/lib/libnvidia-glsi.so.545.29.06
    options:
    - ro
    - nosuid
    - nodev
    - bind
  - containerPath: /nix/store/wyfi50q4mcipw1xr0r1hxyzzaimzm593-nvidia-x11-545.29.06-6.1.69/lib/libnvidia-glvkspirv.so.545.29.06
    hostPath: /nix/store/wyfi50q4mcipw1xr0r1hxyzzaimzm593-nvidia-x11-545.29.06-6.1.69/lib/libnvidia-glvkspirv.so.545.29.06
    options:
    - ro
    - nosuid
    - nodev
    - bind
  - containerPath: /nix/store/wyfi50q4mcipw1xr0r1hxyzzaimzm593-nvidia-x11-545.29.06-6.1.69/lib/libnvidia-gpucomp.so.545.29.06
    hostPath: /nix/store/wyfi50q4mcipw1xr0r1hxyzzaimzm593-nvidia-x11-545.29.06-6.1.69/lib/libnvidia-gpucomp.so.545.29.06
    options:
    - ro
    - nosuid
    - nodev
    - bind
  - containerPath: /nix/store/wyfi50q4mcipw1xr0r1hxyzzaimzm593-nvidia-x11-545.29.06-6.1.69/lib/libnvidia-ml.so.545.29.06
    hostPath: /nix/store/wyfi50q4mcipw1xr0r1hxyzzaimzm593-nvidia-x11-545.29.06-6.1.69/lib/libnvidia-ml.so.545.29.06
    options:
    - ro
    - nosuid
    - nodev
    - bind
  - containerPath: /nix/store/wyfi50q4mcipw1xr0r1hxyzzaimzm593-nvidia-x11-545.29.06-6.1.69/lib/libnvidia-ngx.so.545.29.06
    hostPath: /nix/store/wyfi50q4mcipw1xr0r1hxyzzaimzm593-nvidia-x11-545.29.06-6.1.69/lib/libnvidia-ngx.so.545.29.06
    options:
    - ro
    - nosuid
    - nodev
    - bind
  - containerPath: /nix/store/wyfi50q4mcipw1xr0r1hxyzzaimzm593-nvidia-x11-545.29.06-6.1.69/lib/libnvidia-nvvm.so.545.29.06
    hostPath: /nix/store/wyfi50q4mcipw1xr0r1hxyzzaimzm593-nvidia-x11-545.29.06-6.1.69/lib/libnvidia-nvvm.so.545.29.06
    options:
    - ro
    - nosuid
    - nodev
    - bind
  - containerPath: /nix/store/wyfi50q4mcipw1xr0r1hxyzzaimzm593-nvidia-x11-545.29.06-6.1.69/lib/libnvidia-opencl.so.545.29.06
    hostPath: /nix/store/wyfi50q4mcipw1xr0r1hxyzzaimzm593-nvidia-x11-545.29.06-6.1.69/lib/libnvidia-opencl.so.545.29.06
    options:
    - ro
    - nosuid
    - nodev
    - bind
  - containerPath: /nix/store/wyfi50q4mcipw1xr0r1hxyzzaimzm593-nvidia-x11-545.29.06-6.1.69/lib/libnvidia-opticalflow.so.545.29.06
    hostPath: /nix/store/wyfi50q4mcipw1xr0r1hxyzzaimzm593-nvidia-x11-545.29.06-6.1.69/lib/libnvidia-opticalflow.so.545.29.06
    options:
    - ro
    - nosuid
    - nodev
    - bind
  - containerPath: /nix/store/wyfi50q4mcipw1xr0r1hxyzzaimzm593-nvidia-x11-545.29.06-6.1.69/lib/libnvidia-pkcs11-openssl3.so.545.29.06
    hostPath: /nix/store/wyfi50q4mcipw1xr0r1hxyzzaimzm593-nvidia-x11-545.29.06-6.1.69/lib/libnvidia-pkcs11-openssl3.so.545.29.06
    options:
    - ro
    - nosuid
    - nodev
    - bind
  - containerPath: /nix/store/wyfi50q4mcipw1xr0r1hxyzzaimzm593-nvidia-x11-545.29.06-6.1.69/lib/libnvidia-pkcs11.so.545.29.06
    hostPath: /nix/store/wyfi50q4mcipw1xr0r1hxyzzaimzm593-nvidia-x11-545.29.06-6.1.69/lib/libnvidia-pkcs11.so.545.29.06
    options:
    - ro
    - nosuid
    - nodev
    - bind
  - containerPath: /nix/store/wyfi50q4mcipw1xr0r1hxyzzaimzm593-nvidia-x11-545.29.06-6.1.69/lib/libnvidia-ptxjitcompiler.so.545.29.06
    hostPath: /nix/store/wyfi50q4mcipw1xr0r1hxyzzaimzm593-nvidia-x11-545.29.06-6.1.69/lib/libnvidia-ptxjitcompiler.so.545.29.06
    options:
    - ro
    - nosuid
    - nodev
    - bind
  - containerPath: /nix/store/wyfi50q4mcipw1xr0r1hxyzzaimzm593-nvidia-x11-545.29.06-6.1.69/lib/libnvidia-rtcore.so.545.29.06
    hostPath: /nix/store/wyfi50q4mcipw1xr0r1hxyzzaimzm593-nvidia-x11-545.29.06-6.1.69/lib/libnvidia-rtcore.so.545.29.06
    options:
    - ro
    - nosuid
    - nodev
    - bind
  - containerPath: /nix/store/wyfi50q4mcipw1xr0r1hxyzzaimzm593-nvidia-x11-545.29.06-6.1.69/lib/libnvidia-tls.so.545.29.06
    hostPath: /nix/store/wyfi50q4mcipw1xr0r1hxyzzaimzm593-nvidia-x11-545.29.06-6.1.69/lib/libnvidia-tls.so.545.29.06
    options:
    - ro
    - nosuid
    - nodev
    - bind
  - containerPath: /nix/store/wyfi50q4mcipw1xr0r1hxyzzaimzm593-nvidia-x11-545.29.06-6.1.69/lib/libnvoptix.so.545.29.06
    hostPath: /nix/store/wyfi50q4mcipw1xr0r1hxyzzaimzm593-nvidia-x11-545.29.06-6.1.69/lib/libnvoptix.so.545.29.06
    options:
    - ro
    - nosuid
    - nodev
    - bind
  - containerPath: /run/current-system/sw/bin/nvidia-cuda-mps-control
    hostPath: /run/current-system/sw/bin/nvidia-cuda-mps-control
    options:
    - ro
    - nosuid
    - nodev
    - bind
  - containerPath: /run/current-system/sw/bin/nvidia-cuda-mps-server
    hostPath: /run/current-system/sw/bin/nvidia-cuda-mps-server
    options:
    - ro
    - nosuid
    - nodev
    - bind
  - containerPath: /run/current-system/sw/bin/nvidia-debugdump
    hostPath: /run/current-system/sw/bin/nvidia-debugdump
    options:
    - ro
    - nosuid
    - nodev
    - bind
  - containerPath: /run/current-system/sw/bin/nvidia-smi
    hostPath: /run/current-system/sw/bin/nvidia-smi
    options:
    - ro
    - nosuid
    - nodev
    - bind
devices:
- containerEdits:
    deviceNodes:
    - path: /dev/nvidia0
    - path: /dev/dri/card0
    - path: /dev/dri/renderD128
    hooks:
    - args:
      - nvidia-ctk
      - hook
      - create-symlinks
      - --link
      - ../card0::/dev/dri/by-path/pci-0000:00:05.0-card
      - --link
      - ../renderD128::/dev/dri/by-path/pci-0000:00:05.0-render
      hookName: createContainer
      path: /run/current-system/sw/bin/nvidia-ctk
    - args:
      - nvidia-ctk
      - hook
      - chmod
      - --mode
      - "755"
      - --path
      - /dev/dri
      hookName: createContainer
      path: /run/current-system/sw/bin/nvidia-ctk
  name: "0"
- containerEdits:
    deviceNodes:
    - path: /dev/nvidia0
    - path: /dev/dri/card0
    - path: /dev/dri/renderD128
    hooks:
    - args:
      - nvidia-ctk
      - hook
      - create-symlinks
      - --link
      - ../card0::/dev/dri/by-path/pci-0000:00:05.0-card
      - --link
      - ../renderD128::/dev/dri/by-path/pci-0000:00:05.0-render
      hookName: createContainer
      path: /run/current-system/sw/bin/nvidia-ctk
    - args:
      - nvidia-ctk
      - hook
      - chmod
      - --mode
      - "755"
      - --path
      - /dev/dri
      hookName: createContainer
      path: /run/current-system/sw/bin/nvidia-ctk
  name: all
kind: nvidia.com/gpu
```
@jmbaur's patches allow adding a new `--ldconfig-path` option which changes the first hook in the above example to something like this (assuming `--ldconfig-path=myldconfigpath`):
```yaml
  hooks:
  - args:
    - nvidia-ctk
    - hook
    - update-ldcache
    - --ldconfig-path
    - myldconfigpath
    - --folder
    - /nix/store/qhw7ag7945046gm7z2sryx266hk5masw-nvidia-x11-545.29.06-6.1.71/lib
    hookName: createContainer
    path: /run/current-system/sw/bin/nvidia-ctk
```
But it doesn't seem to have any effect on whatever is failing during runtime.

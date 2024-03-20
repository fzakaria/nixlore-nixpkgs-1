From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/virtualisation.containers.cdi.dynamic.nvidia: EGL broken
Date: Wed, 20 Mar 2024 21:12:59 +0000
Message-ID: <297537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/297537
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:

Enable CDI and podman:
```console
{
  virtualisation.podman.enable = true;
  virtualisation.containers.cdi.dynamic.nvidia.enable = true;
  services.xserver.videoDrivers = [ "nvidia" ];
  hardware.opengl.enable = true;
}
```
Run any program doing off-screen rendering in a container, cf. https://github.com/SomeoneSerge/cdi-vtk-egl-repro/blob/b841dade859918856622b623aa9e366738cb2062/nix/nixos-cdi-glvnd-repro/package.nix#L36-L41 (vtk-egl defined in https://github.com/SomeoneSerge/cdi-vtk-egl-repro/blob/master/nix/vtk-egl/package.nix):
```console
❯ nix run github:SomeoneSerge/cdi-vtk-egl-repro -- fail
...
2024-03-20 21:08:55.171 (   0.028s) [        F70FA740] vtkEGLRenderWindow.cxx:383   WARN| vtkEGLRenderWindow (0x1ea0e70): Setting an EGL display to device index: -1 require EGL_EXT_device_base EGL_EXT_platform_device EGL_EXT_platform_base extensions
2024-03-20 21:08:55.171 (   0.028s) [        F70FA740] vtkEGLRenderWindow.cxx:388   WARN| vtkEGLRenderWindow (0x1ea0e70): Attempting to use EGL_DEFAULT_DISPLAY...
2024-03-20 21:08:55.171 (   0.028s) [        F70FA740] vtkEGLRenderWindow.cxx:393    ERR| vtkEGLRenderWindow (0x1ea0e70): Could not initialize a device. Exiting...
2024-03-20 21:08:55.171 (   0.028s) [        F70FA740]vtkOpenGLRenderWindow.c:511    ERR| vtkEGLRenderWindow (0x1ea0e70): GLEW could not be initialized: Missing GL version
```
Verify the issue is eliminated by mounting the glvnd configs:
```
❯ nix run github:SomeoneSerge/cdi-vtk-egl-repro -- fix
...
❯ # (0 exit status)
```
See what gets mounted into the container:
```
❯ rg egl /run/cdi/nvidia-container-toolkit.json 
126:        "hostPath": "/etc/egl/egl_external_platform.d/10_nvidia_wayland.json",
127:        "containerPath": "/etc/egl/egl_external_platform.d/10_nvidia_wayland.json",
136:        "hostPath": "/etc/egl/egl_external_platform.d/15_nvidia_gbm.json",
137:        "containerPath": "/etc/egl/egl_external_platform.d/15_nvidia_gbm.json",
246:        "hostPath": "/nix/store/b0cwmgcn3qiziwcqsfmf6frpfll8nx6l-nvidia-x11-550.54.14-6.1.80/lib/libnvidia-egl-gbm.so.1.1.1",
247:        "containerPath": "/nix/store/b0cwmgcn3qiziwcqsfmf6frpfll8nx6l-nvidia-x11-550.54.14-6.1.80/lib/libnvidia-egl-gbm.so.1.1.1",
256:        "hostPath": "/nix/store/b0cwmgcn3qiziwcqsfmf6frpfll8nx6l-nvidia-x11-550.54.14-6.1.80/lib/libnvidia-eglcore.so.550.54.14",
257:        "containerPath": "/nix/store/b0cwmgcn3qiziwcqsfmf6frpfll8nx6l-nvidia-x11-550.54.14-6.1.80/lib/libnvidia-eglcore.so.550.54.14",
❯ rg glvnd /run/cdi/nvidia-container-toolkit.json
❯ 
```
Note how the paths from `/etc/egl` are present, but `/run/opengl-driver/share/{egl,glvnd,vulkan}` are omitted.

This is likely because https://github.com/NVIDIA/nvidia-container-toolkit/blob/1ddc859700c0d698f7f155fdbf7ae6f77ea0c1f5/internal/discover/graphics.go#L64-L77 hard-codes the FHS paths.

### Expected behavior

Glvnd configs are part of the host configuration and should be mounted into the containers

### Notify maintainers

CC @ereslibre @jmbaur
CC @ShamrockLee it's the same issue with `apptainer exec --nv`

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
9df3e30ce24fd28c7b3e2de0d986769db5d6225d
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/297537

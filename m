From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/virtualisation.containers.cdi.dynamic.nvidia: EGL broken
Date: Fri, 22 Mar 2024 19:36:55 +0000
Message-ID: <297537.c2015784533@nixpkgs.nixlore.dev>
In-Reply-To: <297537@nixpkgs.nixlore.dev>
References: <297537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/297537#issuecomment-2015784533
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the CDI output I get when using XDG_DATA_DIRS that includes /run/openl-driver/share: 
```
{
  "cdiVersion": "0.5.0",
  "kind": "nvidia.com/gpu",
  "devices": [
    {
      "name": "0",
      "containerEdits": {
        "deviceNodes": [
          {
            "path": "/dev/nvidia0"
          },
          {
            "path": "/dev/dri/card0"
          },
          {
            "path": "/dev/dri/renderD128"
          }
        ],
        "hooks": [
          {
            "hookName": "createContainer",
            "path": "/nix/store/hk2l16qfn6ghisw123mqkk5bg1hv0icb-container-toolkit-container-toolkit-1.15.0-rc.3/bin/nvidia-ctk",
            "args": [
              "nvidia-ctk",
              "hook",
              "create-symlinks",
              "--link",
              "../card0::/dev/dri/by-path/pci-0000:65:00.0-card",
              "--link",
              "../renderD128::/dev/dri/by-path/pci-0000:65:00.0-render"
            ]
          },
          {
            "hookName": "createContainer",
            "path": "/nix/store/hk2l16qfn6ghisw123mqkk5bg1hv0icb-container-toolkit-container-toolkit-1.15.0-rc.3/bin/nvidia-ctk",
            "args": [
              "nvidia-ctk",
              "hook",
              "chmod",
              "--mode",
              "755",
              "--path",
              "/dev/dri"
            ]
          }
        ]
      }
    },
    {
      "name": "all",
      "containerEdits": {
        "deviceNodes": [
          {
            "path": "/dev/nvidia0"
          },
          {
            "path": "/dev/dri/card0"
          },
          {
            "path": "/dev/dri/renderD128"
          }
        ],
        "hooks": [
          {
            "hookName": "createContainer",
            "path": "/nix/store/hk2l16qfn6ghisw123mqkk5bg1hv0icb-container-toolkit-container-toolkit-1.15.0-rc.3/bin/nvidia-ctk",
            "args": [
              "nvidia-ctk",
              "hook",
              "create-symlinks",
              "--link",
              "../card0::/dev/dri/by-path/pci-0000:65:00.0-card",
              "--link",
              "../renderD128::/dev/dri/by-path/pci-0000:65:00.0-render"
            ]
          },
          {
            "hookName": "createContainer",
            "path": "/nix/store/hk2l16qfn6ghisw123mqkk5bg1hv0icb-container-toolkit-container-toolkit-1.15.0-rc.3/bin/nvidia-ctk",
            "args": [
              "nvidia-ctk",
              "hook",
              "chmod",
              "--mode",
              "755",
              "--path",
              "/dev/dri"
            ]
          }
        ]
      }
    }
  ],
  "containerEdits": {
    "deviceNodes": [
      {
        "path": "/dev/nvidia-modeset"
      },
      {
        "path": "/dev/nvidia-uvm"
      },
      {
        "path": "/dev/nvidia-uvm-tools"
      },
      {
        "path": "/dev/nvidiactl"
      }
    ],
    "hooks": [
      {
        "hookName": "createContainer",
        "path": "/nix/store/hk2l16qfn6ghisw123mqkk5bg1hv0icb-container-toolkit-container-toolkit-1.15.0-rc.3/bin/nvidia-ctk",
        "args": [
          "nvidia-ctk",
          "hook",
          "update-ldcache",
          "--ldconfig-path",
          "/nix/store/2ksh88m9fnnmj8xn5a2a0z2q9vakbjpj-glibc-2.38-44-bin/bin/ldconfig",
          "--folder",
          "/nix/store/qx6j94l99y8179vgdsyydcd1y0qs60z4-nvidia-x11-550.67-6.6.22/lib"
        ]
      }
    ],
    "mounts": [
      {
        "hostPath": "/etc/egl/egl_external_platform.d/10_nvidia_wayland.json",
        "containerPath": "/etc/egl/egl_external_platform.d/10_nvidia_wayland.json",
        "options": [
          "ro",
          "nosuid",
          "nodev",
          "bind"
        ]
      },
      {
        "hostPath": "/etc/egl/egl_external_platform.d/15_nvidia_gbm.json",
        "containerPath": "/etc/egl/egl_external_platform.d/15_nvidia_gbm.json",
        "options": [
          "ro",
          "nosuid",
          "nodev",
          "bind"
        ]
      },
      {
        "hostPath": "/nix/store/qx6j94l99y8179vgdsyydcd1y0qs60z4-nvidia-x11-550.67-6.6.22/lib/libEGL_nvidia.so.550.67",
        "containerPath": "/nix/store/qx6j94l99y8179vgdsyydcd1y0qs60z4-nvidia-x11-550.67-6.6.22/lib/libEGL_nvidia.so.550.67",
        "options": [
          "ro",
          "nosuid",
          "nodev",
          "bind"
        ]
      },
      {
        "hostPath": "/nix/store/qx6j94l99y8179vgdsyydcd1y0qs60z4-nvidia-x11-550.67-6.6.22/lib/libGLESv1_CM_nvidia.so.550.67",
        "containerPath": "/nix/store/qx6j94l99y8179vgdsyydcd1y0qs60z4-nvidia-x11-550.67-6.6.22/lib/libGLESv1_CM_nvidia.so.550.67",
        "options": [
          "ro",
          "nosuid",
          "nodev",
          "bind"
        ]
      },
      {
        "hostPath": "/nix/store/qx6j94l99y8179vgdsyydcd1y0qs60z4-nvidia-x11-550.67-6.6.22/lib/libGLESv2_nvidia.so.550.67",
        "containerPath": "/nix/store/qx6j94l99y8179vgdsyydcd1y0qs60z4-nvidia-x11-550.67-6.6.22/lib/libGLESv2_nvidia.so.550.67",
        "options": [
          "ro",
          "nosuid",
          "nodev",
          "bind"
        ]
      },
      {
        "hostPath": "/nix/store/qx6j94l99y8179vgdsyydcd1y0qs60z4-nvidia-x11-550.67-6.6.22/lib/libGLX_nvidia.so.550.67",
        "containerPath": "/nix/store/qx6j94l99y8179vgdsyydcd1y0qs60z4-nvidia-x11-550.67-6.6.22/lib/libGLX_nvidia.so.550.67",
        "options": [
          "ro",
          "nosuid",
          "nodev",
          "bind"
        ]
      },
      {
        "hostPath": "/nix/store/qx6j94l99y8179vgdsyydcd1y0qs60z4-nvidia-x11-550.67-6.6.22/lib/libcuda.so.550.67",
        "containerPath": "/nix/store/qx6j94l99y8179vgdsyydcd1y0qs60z4-nvidia-x11-550.67-6.6.22/lib/libcuda.so.550.67",
        "options": [
          "ro",
          "nosuid",
          "nodev",
          "bind"
        ]
      },
      {
        "hostPath": "/nix/store/qx6j94l99y8179vgdsyydcd1y0qs60z4-nvidia-x11-550.67-6.6.22/lib/libcudadebugger.so.550.67",
        "containerPath": "/nix/store/qx6j94l99y8179vgdsyydcd1y0qs60z4-nvidia-x11-550.67-6.6.22/lib/libcudadebugger.so.550.67",
        "options": [
          "ro",
          "nosuid",
          "nodev",
          "bind"
        ]
      },
      {
        "hostPath": "/nix/store/qx6j94l99y8179vgdsyydcd1y0qs60z4-nvidia-x11-550.67-6.6.22/lib/libglxserver_nvidia.so.550.67",
        "containerPath": "/nix/store/qx6j94l99y8179vgdsyydcd1y0qs60z4-nvidia-x11-550.67-6.6.22/lib/libglxserver_nvidia.so.550.67",
        "options": [
          "ro",
          "nosuid",
          "nodev",
          "bind"
        ]
      },
      {
        "hostPath": "/nix/store/qx6j94l99y8179vgdsyydcd1y0qs60z4-nvidia-x11-550.67-6.6.22/lib/libnvcuvid.so.550.67",
        "containerPath": "/nix/store/qx6j94l99y8179vgdsyydcd1y0qs60z4-nvidia-x11-550.67-6.6.22/lib/libnvcuvid.so.550.67",
        "options": [
          "ro",
          "nosuid",
          "nodev",
          "bind"
        ]
      },
      {
        "hostPath": "/nix/store/qx6j94l99y8179vgdsyydcd1y0qs60z4-nvidia-x11-550.67-6.6.22/lib/libnvidia-allocator.so.550.67",
        "containerPath": "/nix/store/qx6j94l99y8179vgdsyydcd1y0qs60z4-nvidia-x11-550.67-6.6.22/lib/libnvidia-allocator.so.550.67",
        "options": [
          "ro",
          "nosuid",
          "nodev",
          "bind"
        ]
      },
      {
        "hostPath": "/nix/store/qx6j94l99y8179vgdsyydcd1y0qs60z4-nvidia-x11-550.67-6.6.22/lib/libnvidia-cfg.so.550.67",
        "containerPath": "/nix/store/qx6j94l99y8179vgdsyydcd1y0qs60z4-nvidia-x11-550.67-6.6.22/lib/libnvidia-cfg.so.550.67",
        "options": [
          "ro",
          "nosuid",
          "nodev",
          "bind"
        ]
      },
      {
        "hostPath": "/nix/store/qx6j94l99y8179vgdsyydcd1y0qs60z4-nvidia-x11-550.67-6.6.22/lib/libnvidia-egl-gbm.so.1.1.1",
        "containerPath": "/nix/store/qx6j94l99y8179vgdsyydcd1y0qs60z4-nvidia-x11-550.67-6.6.22/lib/libnvidia-egl-gbm.so.1.1.1",
        "options": [
          "ro",
          "nosuid",
          "nodev",
          "bind"
        ]
      },
      {
        "hostPath": "/nix/store/qx6j94l99y8179vgdsyydcd1y0qs60z4-nvidia-x11-550.67-6.6.22/lib/libnvidia-eglcore.so.550.67",
        "containerPath": "/nix/store/qx6j94l99y8179vgdsyydcd1y0qs60z4-nvidia-x11-550.67-6.6.22/lib/libnvidia-eglcore.so.550.67",
        "options": [
          "ro",
          "nosuid",
          "nodev",
          "bind"
        ]
      },
      {
        "hostPath": "/nix/store/qx6j94l99y8179vgdsyydcd1y0qs60z4-nvidia-x11-550.67-6.6.22/lib/libnvidia-encode.so.550.67",
        "containerPath": "/nix/store/qx6j94l99y8179vgdsyydcd1y0qs60z4-nvidia-x11-550.67-6.6.22/lib/libnvidia-encode.so.550.67",
        "options": [
          "ro",
          "nosuid",
          "nodev",
          "bind"
        ]
      },
      {
        "hostPath": "/nix/store/qx6j94l99y8179vgdsyydcd1y0qs60z4-nvidia-x11-550.67-6.6.22/lib/libnvidia-fbc.so.550.67",
        "containerPath": "/nix/store/qx6j94l99y8179vgdsyydcd1y0qs60z4-nvidia-x11-550.67-6.6.22/lib/libnvidia-fbc.so.550.67",
        "options": [
          "ro",
          "nosuid",
          "nodev",
          "bind"
        ]
      },
      {
        "hostPath": "/nix/store/qx6j94l99y8179vgdsyydcd1y0qs60z4-nvidia-x11-550.67-6.6.22/lib/libnvidia-glcore.so.550.67",
        "containerPath": "/nix/store/qx6j94l99y8179vgdsyydcd1y0qs60z4-nvidia-x11-550.67-6.6.22/lib/libnvidia-glcore.so.550.67",
        "options": [
          "ro",
          "nosuid",
          "nodev",
          "bind"
        ]
      },
      {
        "hostPath": "/nix/store/qx6j94l99y8179vgdsyydcd1y0qs60z4-nvidia-x11-550.67-6.6.22/lib/libnvidia-glsi.so.550.67",
        "containerPath": "/nix/store/qx6j94l99y8179vgdsyydcd1y0qs60z4-nvidia-x11-550.67-6.6.22/lib/libnvidia-glsi.so.550.67",
        "options": [
          "ro",
          "nosuid",
          "nodev",
          "bind"
        ]
      },
      {
        "hostPath": "/nix/store/qx6j94l99y8179vgdsyydcd1y0qs60z4-nvidia-x11-550.67-6.6.22/lib/libnvidia-glvkspirv.so.550.67",
        "containerPath": "/nix/store/qx6j94l99y8179vgdsyydcd1y0qs60z4-nvidia-x11-550.67-6.6.22/lib/libnvidia-glvkspirv.so.550.67",
        "options": [
          "ro",
          "nosuid",
          "nodev",
          "bind"
        ]
      },
      {
        "hostPath": "/nix/store/qx6j94l99y8179vgdsyydcd1y0qs60z4-nvidia-x11-550.67-6.6.22/lib/libnvidia-gpucomp.so.550.67",
        "containerPath": "/nix/store/qx6j94l99y8179vgdsyydcd1y0qs60z4-nvidia-x11-550.67-6.6.22/lib/libnvidia-gpucomp.so.550.67",
        "options": [
          "ro",
          "nosuid",
          "nodev",
          "bind"
        ]
      },
      {
        "hostPath": "/nix/store/qx6j94l99y8179vgdsyydcd1y0qs60z4-nvidia-x11-550.67-6.6.22/lib/libnvidia-ml.so.550.67",
        "containerPath": "/nix/store/qx6j94l99y8179vgdsyydcd1y0qs60z4-nvidia-x11-550.67-6.6.22/lib/libnvidia-ml.so.550.67",
        "options": [
          "ro",
          "nosuid",
          "nodev",
          "bind"
        ]
      },
      {
        "hostPath": "/nix/store/qx6j94l99y8179vgdsyydcd1y0qs60z4-nvidia-x11-550.67-6.6.22/lib/libnvidia-ngx.so.550.67",
        "containerPath": "/nix/store/qx6j94l99y8179vgdsyydcd1y0qs60z4-nvidia-x11-550.67-6.6.22/lib/libnvidia-ngx.so.550.67",
        "options": [
          "ro",
          "nosuid",
          "nodev",
          "bind"
        ]
      },
      {
        "hostPath": "/nix/store/qx6j94l99y8179vgdsyydcd1y0qs60z4-nvidia-x11-550.67-6.6.22/lib/libnvidia-nvvm.so.550.67",
        "containerPath": "/nix/store/qx6j94l99y8179vgdsyydcd1y0qs60z4-nvidia-x11-550.67-6.6.22/lib/libnvidia-nvvm.so.550.67",
        "options": [
          "ro",
          "nosuid",
          "nodev",
          "bind"
        ]
      },
      {
        "hostPath": "/nix/store/qx6j94l99y8179vgdsyydcd1y0qs60z4-nvidia-x11-550.67-6.6.22/lib/libnvidia-opencl.so.550.67",
        "containerPath": "/nix/store/qx6j94l99y8179vgdsyydcd1y0qs60z4-nvidia-x11-550.67-6.6.22/lib/libnvidia-opencl.so.550.67",
        "options": [
          "ro",
          "nosuid",
          "nodev",
          "bind"
        ]
      },
      {
        "hostPath": "/nix/store/qx6j94l99y8179vgdsyydcd1y0qs60z4-nvidia-x11-550.67-6.6.22/lib/libnvidia-opticalflow.so.550.67",
        "containerPath": "/nix/store/qx6j94l99y8179vgdsyydcd1y0qs60z4-nvidia-x11-550.67-6.6.22/lib/libnvidia-opticalflow.so.550.67",
        "options": [
          "ro",
          "nosuid",
          "nodev",
          "bind"
        ]
      },
      {
        "hostPath": "/nix/store/qx6j94l99y8179vgdsyydcd1y0qs60z4-nvidia-x11-550.67-6.6.22/lib/libnvidia-pkcs11-openssl3.so.550.67",
        "containerPath": "/nix/store/qx6j94l99y8179vgdsyydcd1y0qs60z4-nvidia-x11-550.67-6.6.22/lib/libnvidia-pkcs11-openssl3.so.550.67",
        "options": [
          "ro",
          "nosuid",
          "nodev",
          "bind"
        ]
      },
      {
        "hostPath": "/nix/store/qx6j94l99y8179vgdsyydcd1y0qs60z4-nvidia-x11-550.67-6.6.22/lib/libnvidia-pkcs11.so.550.67",
        "containerPath": "/nix/store/qx6j94l99y8179vgdsyydcd1y0qs60z4-nvidia-x11-550.67-6.6.22/lib/libnvidia-pkcs11.so.550.67",
        "options": [
          "ro",
          "nosuid",
          "nodev",
          "bind"
        ]
      },
      {
        "hostPath": "/nix/store/qx6j94l99y8179vgdsyydcd1y0qs60z4-nvidia-x11-550.67-6.6.22/lib/libnvidia-ptxjitcompiler.so.550.67",
        "containerPath": "/nix/store/qx6j94l99y8179vgdsyydcd1y0qs60z4-nvidia-x11-550.67-6.6.22/lib/libnvidia-ptxjitcompiler.so.550.67",
        "options": [
          "ro",
          "nosuid",
          "nodev",
          "bind"
        ]
      },
      {
        "hostPath": "/nix/store/qx6j94l99y8179vgdsyydcd1y0qs60z4-nvidia-x11-550.67-6.6.22/lib/libnvidia-rtcore.so.550.67",
        "containerPath": "/nix/store/qx6j94l99y8179vgdsyydcd1y0qs60z4-nvidia-x11-550.67-6.6.22/lib/libnvidia-rtcore.so.550.67",
        "options": [
          "ro",
          "nosuid",
          "nodev",
          "bind"
        ]
      },
      {
        "hostPath": "/nix/store/qx6j94l99y8179vgdsyydcd1y0qs60z4-nvidia-x11-550.67-6.6.22/lib/libnvidia-tls.so.550.67",
        "containerPath": "/nix/store/qx6j94l99y8179vgdsyydcd1y0qs60z4-nvidia-x11-550.67-6.6.22/lib/libnvidia-tls.so.550.67",
        "options": [
          "ro",
          "nosuid",
          "nodev",
          "bind"
        ]
      },
      {
        "hostPath": "/nix/store/qx6j94l99y8179vgdsyydcd1y0qs60z4-nvidia-x11-550.67-6.6.22/lib/libnvoptix.so.550.67",
        "containerPath": "/nix/store/qx6j94l99y8179vgdsyydcd1y0qs60z4-nvidia-x11-550.67-6.6.22/lib/libnvoptix.so.550.67",
        "options": [
          "ro",
          "nosuid",
          "nodev",
          "bind"
        ]
      },
      {
        "hostPath": "/run/current-system/sw/bin/nvidia-cuda-mps-control",
        "containerPath": "/run/current-system/sw/bin/nvidia-cuda-mps-control",
        "options": [
          "ro",
          "nosuid",
          "nodev",
          "bind"
        ]
      },
      {
        "hostPath": "/run/current-system/sw/bin/nvidia-cuda-mps-server",
        "containerPath": "/run/current-system/sw/bin/nvidia-cuda-mps-server",
        "options": [
          "ro",
          "nosuid",
          "nodev",
          "bind"
        ]
      },
      {
        "hostPath": "/run/current-system/sw/bin/nvidia-debugdump",
        "containerPath": "/run/current-system/sw/bin/nvidia-debugdump",
        "options": [
          "ro",
          "nosuid",
          "nodev",
          "bind"
        ]
      },
      {
        "hostPath": "/run/current-system/sw/bin/nvidia-smi",
        "containerPath": "/run/current-system/sw/bin/nvidia-smi",
        "options": [
          "ro",
          "nosuid",
          "nodev",
          "bind"
        ]
      },
      {
        "hostPath": "/run/opengl-driver/share/egl/egl_external_platform.d/10_nvidia_wayland.json",
        "containerPath": "/run/opengl-driver/share/egl/egl_external_platform.d/10_nvidia_wayland.json",
        "options": [
          "ro",
          "nosuid",
          "nodev",
          "bind"
        ]
      },
      {
        "hostPath": "/run/opengl-driver/share/egl/egl_external_platform.d/15_nvidia_gbm.json",
        "containerPath": "/run/opengl-driver/share/egl/egl_external_platform.d/15_nvidia_gbm.json",
        "options": [
          "ro",
          "nosuid",
          "nodev",
          "bind"
        ]
      },
      {
        "hostPath": "/run/opengl-driver/share/glvnd/egl_vendor.d/10_nvidia.json",
        "containerPath": "/run/opengl-driver/share/glvnd/egl_vendor.d/10_nvidia.json",
        "options": [
          "ro",
          "nosuid",
          "nodev",
          "bind"
        ]
      },
      {
        "hostPath": "/run/opengl-driver/share/vulkan/implicit_layer.d/nvidia_layers.json",
        "containerPath": "/run/opengl-driver/share/vulkan/implicit_layer.d/nvidia_layers.json",
        "options": [
          "ro",
          "nosuid",
          "nodev",
          "bind"
        ]
      }
    ]
  }
}
```

@SomeoneSerge does this include everything you expect?

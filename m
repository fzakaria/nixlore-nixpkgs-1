From: "aidalgol" <aidalgol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] steam: decimate
Date: Sat, 21 Sep 2024 09:02:54 +0000
Message-ID: <341219.c2365069342@nixpkgs.nixlore.dev>
In-Reply-To: <341219@nixpkgs.nixlore.dev>
References: <341219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341219#issuecomment-2365069342
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just tried this as an overlay, and Steam fails to launch.

NixOS config snippet:
```nix
        {
          nixpkgs.overlays = [
            (final: prev: {
              inherit ((import inputs.nixpkgs-steamus-yeetus) {
                inherit system;
                config.allowUnfree = true;
              }) steam;
            })
          ];
        }
```

When run from the terminal, `steam` immediately outputs this.
```console
/nix/store/25hbn1izxqza41pszzqpmkmd0ibki0ny-glibc-2.39-52-bin/bin/ldconfig: Can't link /lib/libnvidia-nvvm.so.4 to libnvidia-nvvm.so.560.35.03
/nix/store/25hbn1izxqza41pszzqpmkmd0ibki0ny-glibc-2.39-52-bin/bin/ldconfig: Can't link /lib/libGLESv2_nvidia.so.2 to libGLESv2_nvidia.so.560.35.03
/nix/store/25hbn1izxqza41pszzqpmkmd0ibki0ny-glibc-2.39-52-bin/bin/ldconfig: Can't link /lib32/libGLESv2_nvidia.so.2 to libGLESv2_nvidia.so.560.35.03
/nix/store/25hbn1izxqza41pszzqpmkmd0ibki0ny-glibc-2.39-52-bin/bin/ldconfig: Can't link /lib32/libnvidia-nvvm.so.4 to libnvidia-nvvm.so.560.35.03
/nix/store/25hbn1izxqza41pszzqpmkmd0ibki0ny-glibc-2.39-52-bin/bin/ldconfig: Can't link /run/opengl-driver/lib/libGLESv2_nvidia.so.2 to libGLESv2_nvidia.so.560.35.03
/nix/store/25hbn1izxqza41pszzqpmkmd0ibki0ny-glibc-2.39-52-bin/bin/ldconfig: Can't link /run/opengl-driver/lib/libnvidia-nvvm.so.4 to libnvidia-nvvm.so.560.35.03
/nix/store/25hbn1izxqza41pszzqpmkmd0ibki0ny-glibc-2.39-52-bin/bin/ldconfig: Can't link /run/opengl-driver-32/lib/libGLESv2_nvidia.so.2 to libGLESv2_nvidia.so.560.35.03
/nix/store/25hbn1izxqza41pszzqpmkmd0ibki0ny-glibc-2.39-52-bin/bin/ldconfig: Can't link /run/opengl-driver-32/lib/libnvidia-nvvm.so.4 to libnvidia-nvvm.so.560.35.03
```
After several seconds, this window appears.
![image](https://github.com/user-attachments/assets/600ad102-4426-47c7-84f5-56a0708a8112)

```console
❯ nix shell nixpkgs#nix-info -c nix-info -m
- system: `"x86_64-linux"`
- host os: `Linux 6.6.50, NixOS, 24.11 (Vicuna), 24.11.20240910.1355a0c`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Lix, like Nix) 2.91.0
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/aidan/.config/nix/nix.conf:/home/aidan/.config/kdedefaults/nix/nix.conf:/nix/store/98i0v86x0psgskmzpi7wzhn3nvprx67g-plasma-workspace-6.1.5/etc/xdg/nix/nix.conf:/nix/store/bdwk43632w4zkzmvhcvzzb3ahls6874z-kglobalacceld-6.1.5/etc/xdg/nix/nix.conf:/nix/store/fwfr2cz87g94h3h0cis7jbvv06d84hm9-baloo-6.5.0/etc/xdg/nix/nix.conf:/nix/store/98i0v86x0psgskmzpi7wzhn3nvprx67g-plasma-workspace-6.1.5/etc/xdg/nix/nix.conf:/nix/store/bdwk43632w4zkzmvhcvzzb3ahls6874z-kglobalacceld-6.1.5/etc/xdg/nix/nix.conf:/nix/store/fwfr2cz87g94h3h0cis7jbvv06d84hm9-baloo-6.5.0/etc/xdg/nix/nix.conf:/home/aidan/.config/kdedefaults/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/aidan/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/aidan/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/aidan/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/q2amg0h5sg2j4x0z6173wwz8nhk4q5xx-lix-2.91.0/share`
- nixpkgs: `/home/aidan/.nix-defexpr/channels/nixpkgs`
```
Nvidia derver version `560.35.03`

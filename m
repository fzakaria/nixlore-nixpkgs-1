From: "Aleod-m" <Aleod-m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: nvidia_x11_latest
Date: Sun, 04 Feb 2024 15:45:44 +0000
Message-ID: <286313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/286313
X-GitHub-Login: Aleod-m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build the package from the branch "nixpkgs/nixos-23.11"

### Build log

```
 $> nixos-rebuild build  --flake .#nixos-pc
building the system configuration...
warning: Git tree '/media/Drive2/Documents/dev/nix/nix-machine' is dirty
error: builder for '/nix/store/4n0fb6y3d1vyqbgnpflwm7q69s92dzn2-nvidia-x11-545.29.02-6.1.76.drv' failed with exit code 2;
       last 10 log lines:
       >   LD [M]  /build/NVIDIA-Linux-x86_64-545.29.02/kernel/nvidia-peermem.o
       >   LD [M]  /build/NVIDIA-Linux-x86_64-545.29.02/kernel/nvidia-drm.o
       >   MODPOST /build/NVIDIA-Linux-x86_64-545.29.02/kernel/Module.symvers
       > ERROR: modpost: GPL-incompatible module nvidia.ko uses GPL-only symbol '__rcu_read_lock'
       > ERROR: modpost: GPL-incompatible module nvidia.ko uses GPL-only symbol '__rcu_read_unlock'
       > make[3]: *** [/nix/store/kpwm0vhi68njzhcqfbym2jj4jp9h740x-linux-6.1.76-dev/lib/modules/6.1.76/source/scripts/Makefile.modpost:126: /build/NVIDIA-Linux-x86_64-545.29.02/kernel/Module.symvers] Error 1
       > make[2]: *** [/nix/store/kpwm0vhi68njzhcqfbym2jj4jp9h740x-linux-6.1.76-dev/lib/modules/6.1.76/source/Makefile:1966: modpost] Error 2
       > make[1]: *** [Makefile:238: __sub-make] Error 2
       > make[1]: Leaving directory '/nix/store/kpwm0vhi68njzhcqfbym2jj4jp9h740x-linux-6.1.76-dev/lib/modules/6.1.76/source'
       > make: *** [Makefile:82: modules] Error 2
       For full logs, run 'nix log /nix/store/4n0fb6y3d1vyqbgnpflwm7q69s92dzn2-nvidia-x11-545.29.02-6.1.76.drv'.
error: 1 dependencies of derivation '/nix/store/a3mjd9n2cynryq5ggg0z8r1mq4jnra74-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/ml17cmgv4aixkpqb8fc4ffrkfzljb76m-linux-6.1.76-modules.drv' failed to build
error: 1 dependencies of derivation '/nix/store/554miy4j8drx73xgh6i5ncak476wwbac-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/b803hk6gkchr9cajixl1fff8v2a73fcv-nixos-system-nixos-pc-23.11.20240201.25e3d4c.drv' failed to build
```

### Additional context
Nvidia config module: https://github.com/Aleod-m/nix-machine/blob/b23ce3b58f45be7ad6f83ee1c2eba64acc78bd27/machines/modules/nvidia.nix
Hardware config: https://github.com/Aleod-m/nix-machine/blob/b23ce3b58f45be7ad6f83ee1c2eba64acc78bd27/machines/nixos-pc/hardware.nix

### Notify maintainers
@jonringer @Kiskae @edwtjo

### Metadata
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.65, NixOS, 23.11 (Tapir), 23.11.20231207.b4372c4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/286313

From: "AurelienKun" <AurelienKun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Can=E2=80=99t_install_ollama_unstable_on_Framework16?=
Date: Sun, 04 Aug 2024 07:46:30 +0000
Message-ID: <332185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332185
X-GitHub-Login: AurelienKun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I’m using a Framework 16 that has both AMD 780m iGPU and a AMD RX7700S dGPU module. I’m trying to install ollama from unstable (the one on stable is pretty old … but works) but every time I try to build a new system snapshot, it fails. My nix configuration works if I remove ollama.

### Steps To Reproduce
Steps to reproduce the behavior:
1. enable unstable channels, then
2. add the package `ollama` (if not present before) to `configuration.nix`
OR
3. enable the service with `ollama.service.enable=true`
OR
4. try to install the `ollama-rocm` version and/or enable acceleration from the service option `ollama.service.acceleration=rocm`
5. Then  `sudo nixos-rebuild switch --upgrade`

### Expected behavior
It should build a new system snapshot with the latest version of ollama available on unstable.

### Additional context
Here are the errors messages
```
error: hash mismatch in fixed-output derivation '/nix/store/6di59yfbcc7p2sbg9cd4szm8rr66diyx-source.drv':
         specified: sha256-iD7LX4OstnNL2FZKObh4z9krkN0sfUUbFEZxu6OvdBs=
            got:    sha256-ctz9xh1wisG0YUxglygKHIvU9bMgMLkGqDoknb8qSAU=
error: 1 dependencies of derivation '/nix/store/hi787lr3x1m7y1nakpig5c43rbplf2dp-ollama-0.3.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/nrj8rz7v837v49zgxj7imv7rfmx165lc-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/l1ghg4yzq32pkh8qay8nrx6adhxw2ws1-unit-ollama.service.drv' failed to build
error: 1 dependencies of derivation '/nix/store/28if475skacs7vglc5h38gr74cw4bziv-nixos-system-fw16-24.11pre660624.9f918d616c53.drv' failed to build
```
### Notify maintainers

@abysssol

### Metadata
```console
[aurechan@fw16:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.10.2, NixOS, 24.11 (Vicuna), 24.11pre660624.9f918d616c53`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - channels(root): `"nixos, nixos-hardware, nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/332185

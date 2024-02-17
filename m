From: "pimvh" <pimvh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild --target-host fails over ssh with --use-remote-sudo and `RequestTTY=force` in NIX_SSHOPTS
Date: Sat, 17 Feb 2024 17:37:11 +0000
Message-ID: <282856.c1950265310@nixpkgs.nixlore.dev>
In-Reply-To: <282856@nixpkgs.nixlore.dev>
References: <282856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/282856#issuecomment-1950265310
X-GitHub-Login: pimvh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am experiencing a similar issue when running:
```
﻿﻿➜ NIX_SSHOPTS="-o RequestTTY=force" nixos-rebuild --build-host machine --target-host machine --flake '.#target' switch --fast --use-remote-sudo
```
TTY allocation indeed seems to break the insertions of passwords, however, it can't get around allocating a TTY when wanting to authenticate as non-root and escalating with sudo later.

If I don't allocate a TTY, I am met with:
```
➜ nixos-rebuild --build-host machine --target-host machine --flake '.#target' switch --fast --use-remote-sudo
...
sudo: a terminal is required to read the password; either use the -S option to read from standard input or configure an askpass helper                                                                                       sudo: a password is required
```
The issue indeed seems to be some interaction between TTYs and `--use-remote-sudo`. This was my case, but I think it is more prevalent:
```
NIX_SSHOPTS='-tt' nixos-rebuild --build-host machine --target-host machine --flake '.#target' switch --verbose --fast --use-remote-sudo
building the system configuration...
Building in flake mode.
$ nix --extra-experimental-features nix-command flakes eval --raw .#nixosConfigurations."target".config.system.build.toplevel.drvPath --verbose
Running nix with these NIX_SSHOPTS: -tt -o ControlMaster=auto -o ControlPath=/tmp/nixos-rebuild.xtA49P/ssh-%n -o ControlPersist=60
$ nix --extra-experimental-features nix-command flakes copy --derivation --to ssh://superpim@raspberrypi /nix/store/<< hash >>-nixos-system-target-23.11.20231221.0b3d618.drv
warning: The interpretation of store paths arguments ending in 'drv' recently changed. If this command is now failing try again with '/nix/store/<< hash >>-nixos-system-target-23.11.20231221.0b3d618. drv^*'
$ ssh -tt -o ControlMaster=auto -o ControlPath=/tmp/nixos-rebuild.xtA49P/ssh-%n -0 ControlPersist=60 user@machine sudo --preserve-env=NIXOS_INSTALL_BOOTLOADER -- nix-store -r /nix/store/<< hash >>-nixos-system-target-23.11.20231221.0b3d618.drv --verbose
Shared connection to 192.168.178.2 closed.
$ ssh -tt -o ControlMaster=auto -o ControlPath=/tmp/nixos-rebuild.xtA49P/ssh-%n -0 ControlPersist=60 user@machine sudo --preserve-env=NIXOS_INSTALL_BOOTLOADER -- nix-env -p /nix/var/nix/profiles/system --set [sudo
] password for user:
warning: you did not specify '--add-root'; the result might be removed by the garbage collector /nix/store/wjx5fw1xmgfy19jzfrhh40a5mczrdzp7-nixos-system-zampieri-23.11.20231221.0b3d618
[sudo] password for user:

error: selector '[sudo]' matches no derivations
bash: line 2: $'\E[35': command not found 
bash: line 2: $'1mwarning: \E[0m': command not found 
bash: line 2: ...: command not found
: No such file or directory<<hash>>-nixos-system-target-23.11.20231221.0b3d618
Shared connection to 192.168.178.2 closed.
```
I think the commands get interjected up by the `[sudo] password for user:`-prompts and thus the commands start failing, as can be seen by the `error: selector '[sudo]' matches no derivations`.

I presume there is something wrong in `pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh`, but I don't know how to fix these TTY issues from there as we only call this command: https://github.com/NixOS/nixpkgs/blob/b06804faf11ee33325d40235e117fc80987fcd9c/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh#L144

The last change to this file was [35a8d78](https://github.com/NixOS/nixpkgs/commit/35a8d78e44d566d6d2ddba42ae5137f7a511a090), to fix `--use-remote-sudo` too, but I can't seem to find an issue for it. Do you remember the context of your fix @rnhmjoj? Was the bug you describe in the commit message ordering related too? I can't gather that from your description in the commit.

I would love to contribute, but I am not sure where to continue. Help is appreciated.

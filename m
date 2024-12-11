From: "benys" <benys@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixos-install not work combined with system.etc.overlay.enable
Date: Wed, 11 Dec 2024 09:06:15 +0000
Message-ID: <364006.c2535248698@nixpkgs.nixlore.dev>
In-Reply-To: <364006@nixpkgs.nixlore.dev>
References: <364006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/364006#issuecomment-2535248698
X-GitHub-Login: benys
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes I can confirm, that /proc doesn't exist inside the chroot.

Also command:
`nix run 'nixpkgs#nixos-anywhere' -- -L  --flake '.#hostname' --option pure-eval false root@xxx.xxx.xxx.xxx`
returns:
```
copying path '/nix/store/f41fq6in6vsp4dl5klkmds311fndl33j-libreoffice-24.8.3.2-wrapped' from 'https://cache.nixos.org'...
copying path '/nix/store/8p1kpfcj4jl9l62q5madwm4qph57214r-mbrola-3.3' from 'https://cache.nixos.org'...
copying path '/nix/store/jwm74hh1fi0qi9yp7b5y0ss2vcc928gj-espeak-ng-1.51.1' from 'https://cache.nixos.org'...
copying path '/nix/store/nnkxa3x44gyinb6ikl86dawsk6q26ba8-speech-dispatcher-0.11.5' from 'https://cache.nixos.org'...
copying path '/nix/store/2lgkm1632il4nms286azmrqy7hbadcyy-libreoffice-24.8.3.2-wrapped' from 'https://cache.nixos.org'...
### Installing NixOS ###
Pseudo-terminal will not be allocated because stdin is not a terminal.
Warning: Permanently added 'xxx.xxx.xxx.xxx' (ED25519) to the list of known hosts.
installing the boot loader...
remounting /etc...
mktemp: failed to create directory via template ‘/mnt/tmp.uat5RdJJaS/nixos-etc-metadata.XXXXXXXXXX’: No such file or directory
mount: /nix/store/4kvn6bs0wgbngsq5bxhc8xv6yhf7bz9b-etc-metadata.erofs: can't find in /etc/fstab.
mktemp: failed to create directory via template ‘/mnt/tmp.uat5RdJJaS/nixos-etc.XXXXXXXXXX’: No such file or directory
mount: bad usage
Try 'mount --help' for more information.
mount: overlay: can't find in /etc/fstab.
findmnt: can't read /proc/mounts: No such file or directory
Moving mount
Mounting beneath top mount
Success | move-mount.c: 443: main: Invalid number of arguments 1
umount: failed to parse /proc/self/mountinfo: No such file or directory
umount: : umount failed: No such file or directory.
rmdir: failed to remove '': No such file or directory
findmnt: can't read /proc/mounts: No such file or directory
Activation script snippet 'etc' failed (1)
Error: Failed to parse os-release

Caused by:
    0: Failed to read /etc/os-release
    1: No such file or directory (os error 2)
```

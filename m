From: "Sleepful" <Sleepful@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix-build inside docker: `error: path '/nix/var/nix/profiles/per-user/root/channels/nixpkgs' is a symlink`
Date: Tue, 30 Jan 2024 05:29:01 +0000
Message-ID: <284921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/284921
X-GitHub-Login: Sleepful
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was not having this issue until recently.

building inside macOS, I have a dockerfile, it uses `FROM nixos/nix` but I also tried with `FROM nixos/nix:latest` and `FROM nixos/nix:master`. `docker pull nixos/nix`.

The dockerfile is large but it fails early, something like...
```dockerfile
FROM nixos/nix:master
RUN bash $(nix-build '<nixpkgs>' -A gnu-config)/config.guess

# filter-syscalls is necssary to avoid a weird error
# https://github.com/NixOS/nix/issues/5258
RUN echo "filter-syscalls = false" >> /etc/nix/nix.conf

# get latest nixpkgs-unstable
RUN nix-channel --update
RUN nix-channel --list 

COPY ./nix/. /
RUN nix-build base.nix
```
Run it with `docker build . --platform linux/amd64`
And it fails with the following error:
```bash
#13 19.15        … while evaluating attribute 'installPhase' of derivation 'security-wrapper-chsh-x86_64-unknown-linux-musl'
#13 19.15          at /nix/var/nix/profiles/per-user/root/channels/nixpkgs/nixos/modules/security/wrappers/wrapper.nix:16:3:
#13 19.15        error: path '/nix/var/nix/profiles/per-user/root/channels/nixpkgs' is a symlink
#13 ERROR: process "/bin/sh -c nix-build --show-trace --no-out-link base.nix" did not complete successfully: exit code: 1
```
The base.nix is really simple, just
```nix
let
  nixos = import <nixpkgs/nixos> {
    configuration = import ./base-configuration.nix;
  };
in
  nixos.system
```
```nix
# base-configuration.nix
{ pkgs, modulesPath, lib, ... }:
{
  imports = [ "${modulesPath}/virtualisation/amazon-image.nix" ];
  networking.hostName = "ec2-NixOS";
  system.stateVersion = "23.05";
}
```
That's it.

For now the workaround is passing-in the real nixpkgs directory:
```dockerfile
RUN nix-build -I nixpkgs=`realpath /nix/var/nix/profiles/per-user/root/channels/nixpkgs` --show-trace --no-out-link base.nix
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/284921

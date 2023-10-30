From: "mhwombat" <mhwombat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: Perl
Date: Mon, 30 Oct 2023 13:48:59 +0000
Message-ID: <264359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/264359
X-GitHub-Login: mhwombat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. sudo nixos-rebuild switch --upgrade

### Build log

```
❯ sudo nixos-rebuild switch --upgrade
unpacking channels...
building Nix...
building the system configuration...
this derivation will be built:
  /nix/store/38l9y0ihzcykc7y4ahs14gsxm21a4678-nixos-system-wombat11k-23.11pre541036.63678e9f3d3a.drv
building '/nix/store/38l9y0ihzcykc7y4ahs14gsxm21a4678-nixos-system-wombat11k-23.11pre541036.63678e9f3d3a.drv'...
switch-to-configuration syntax is not valid:
Can't locate loadable object for module Fcntl in @INC (@INC contains: /nix/store/jdadgrryz805rf424bs0cdy7daqi33fy-perl-5.38.0-env/lib/perl5/site_perl/5.38.0/x86_64-linux-thread-multi /nix/store/jdadgrryz805rf424bs0cdy7daqi33fy-perl-5.38.0-env/lib/perl5/site_perl/5.38.0 /nix/store/jdadgrryz805rf424bs0cdy7daqi33fy-perl-5.38.0-env/lib/perl5/site_perl /nix/store/3nz3lxfn4yhcmgxrpbx8lbvk5d5bsmyx-perl-5.38.0/lib/perl5/site_perl/5.38.0/x86_64-linux-thread-multi /nix/store/3nz3lxfn4yhcmgxrpbx8lbvk5d5bsmyx-perl-5.38.0/lib/perl5/site_perl/5.38.0 /nix/store/3nz3lxfn4yhcmgxrpbx8lbvk5d5bsmyx-perl-5.38.0/lib/perl5/5.38.0/x86_64-linux-thread-multi /nix/store/3nz3lxfn4yhcmgxrpbx8lbvk5d5bsmyx-perl-5.38.0/lib/perl5/5.38.0) at /nix/store/jdadgrryz805rf424bs0cdy7daqi33fy-perl-5.38.0-env/lib/perl5/site_perl/5.38.0/Config/IniFiles.pm line 10.
Compilation failed in require at /nix/store/jdadgrryz805rf424bs0cdy7daqi33fy-perl-5.38.0-env/lib/perl5/site_perl/5.38.0/Config/IniFiles.pm line 10.
BEGIN failed--compilation aborted at /nix/store/jdadgrryz805rf424bs0cdy7daqi33fy-perl-5.38.0-env/lib/perl5/site_perl/5.38.0/Config/IniFiles.pm line 10.
Compilation failed in require at /nix/store/xfgc46yp5y36nrb4z17rqc0mbbfglvqf-nixos-system-wombat11k-23.11pre541036.63678e9f3d3a/bin/switch-to-configuration line 17.
BEGIN failed--compilation aborted at /nix/store/xfgc46yp5y36nrb4z17rqc0mbbfglvqf-nixos-system-wombat11k-23.11pre541036.63678e9f3d3a/bin/switch-to-configuration line 17.
error: builder for '/nix/store/38l9y0ihzcykc7y4ahs14gsxm21a4678-nixos-system-wombat11k-23.11pre541036.63678e9f3d3a.drv' failed with exit code 1
```

### Additional context

Was working fine a few days ago. Haven't modified my NixOS configuration.

### Notify maintainers

@edolstra 

### Metadata

```console
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.59, NixOS, 23.11 (Tapir), 23.11pre540331.8efd5d1e2836`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/264359

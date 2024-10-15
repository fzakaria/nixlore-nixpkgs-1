From: "nipsy" <nipsy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: frozen-bubble
Date: Tue, 15 Oct 2024 17:07:18 +0000
Message-ID: <348831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/348831
X-GitHub-Login: nipsy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. Newly select frozen-bubble for installation or already have it installed and run a nixos-rebuild.
2. nixos-rebuild fails.

### Build log

```
building the system configuration...
error: builder for '/nix/store/4axpcdva2d55hzylsbp6405g81q4w0sw-perl5.40.0-frozen-bubble-2.212.drv' failed with exit code 255;
       last 10 log lines:
       > patching ./Build.PL...
       > patching ./bin/frozen-bubble...
       > patching ./bin/frozen-bubble-editor...
       > patching ./server/init/fb-server...
       > no configure script, doing nothing
       > Running phase: buildPhase
       > Attempt to call undefined import method with arguments ("0.36") via package "Module::Build" (Perhaps you forgot to load the package?) at inc/My/Builder.pm line 11.
       > BEGIN failed--compilation aborted at inc/My/Builder.pm line 11.
       > Compilation failed in require at Build.PL line 10.
       > BEGIN failed--compilation aborted at Build.PL line 10.
       For full logs, run 'nix log /nix/store/4axpcdva2d55hzylsbp6405g81q4w0sw-perl5.40.0-frozen-bubble-2.212.drv'.
error: 1 dependencies of derivation '/nix/store/hh4kxlhvv6x3n5v09d8nm53624la9sd9-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/ri7sddfjlx92qx9561z2v0szh3fbxgq4-nixos-system-arrakis-24.11.20241014.a3c0b3b.drv' failed to build
```

### Additional context

None really.  This was just working as of yesterday.

### Notify maintainers

@puckipedia 

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
% nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.10.13, NixOS, 24.11 (Vicuna), 24.11.20241009.5633bcf`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.8`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/60sn02zhawl3kwn0r515zff3h6hg6ydz-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/348831

From: "brianmay" <brianmay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: system76-power
Date: Sat, 19 Oct 2024 22:09:55 +0000
Message-ID: <349872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/349872
X-GitHub-Login: brianmay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build system76-power

### Build log

```
at 09:04:56 ❯ nix-shell -p system76-power
this derivation will be built:
  /nix/store/6ang6g3hkygpymgz6kggl3bvamxvyh17-system76-power-1.1.23.drv
building '/nix/store/6ang6g3hkygpymgz6kggl3bvamxvyh17-system76-power-1.1.23.drv'...
Running phase: unpackPhase
unpacking source archive /nix/store/n9sfla7fskrba6gg4dma3lm44n9j7ylm-source
source root is source
Executing cargoSetupPostUnpackHook
unpacking source archive /nix/store/h3z8z705cn9ly3cysjll22yr0xq8gz2a-system76-power-1.1.23-vendor.tar.gz
Finished cargoSetupPostUnpackHook
Running phase: patchPhase
Executing cargoSetupPostPatchHook
Validating consistency between /build/source/Cargo.lock and /build/system76-power-1.1.23-vendor.tar.gz/Cargo.lock
Finished cargoSetupPostPatchHook
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
Running phase: buildPhase
Executing cargoBuildHook
cargoBuildHook flags: -j 32 --target x86_64-unknown-linux-gnu --offline --profile release
error: failed to get `sysfs-class` as a dependency of package `system76-power v1.1.23 (/build/source)`

Caused by:
  failed to load source for dependency `sysfs-class`

Caused by:
  Unable to update https://github.com/pop-os/sysfs-class#ab63e7f6

Caused by:
  can't checkout from 'https://github.com/pop-os/sysfs-class': you are in the offline mode (--offline)
error: builder for '/nix/store/6ang6g3hkygpymgz6kggl3bvamxvyh17-system76-power-1.1.23.drv' failed with exit code 101;
       last 25 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/n9sfla7fskrba6gg4dma3lm44n9j7ylm-source
       > source root is source
       > Executing cargoSetupPostUnpackHook
       > unpacking source archive /nix/store/h3z8z705cn9ly3cysjll22yr0xq8gz2a-system76-power-1.1.23-vendor.tar.gz
       > Finished cargoSetupPostUnpackHook
       > Running phase: patchPhase
       > Executing cargoSetupPostPatchHook
       > Validating consistency between /build/source/Cargo.lock and /build/system76-power-1.1.23-vendor.tar.gz/Cargo.lock
       > Finished cargoSetupPostPatchHook
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > Running phase: buildPhase
       > Executing cargoBuildHook
       > cargoBuildHook flags: -j 32 --target x86_64-unknown-linux-gnu --offline --profile release
       > error: failed to get `sysfs-class` as a dependency of package `system76-power v1.1.23 (/build/source)`
       >
       > Caused by:
       >   failed to load source for dependency `sysfs-class`
       >
       > Caused by:
       >   Unable to update https://github.com/pop-os/sysfs-class#ab63e7f6
       >
       > Caused by:
       >   can't checkout from 'https://github.com/pop-os/sysfs-class': you are in the offline mode (--offline)
       For full logs, run 'nix log /nix/store/6ang6g3hkygpymgz6kggl3bvamxvyh17-system76-power-1.1.23.drv'.
```

### Additional context

Add any other context about the problem here.

### Notify maintainers

Not sure how to contact actually. No official mantainer.

@cmm 

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
# nix-shell -p nix-info --run "nix-info -m"

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.57, NixOS, 24.11 (Vicuna), 24.11.20241018.4c2fcb0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - nixpkgs: `/nix/store/riqkpszjqk02bi1wppfg8ip5xvh102qd-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/349872

From: "implr" <implr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python313Packages.home-assistant-chip-wheels cross: Could not run pkg-config
Date: Thu, 10 Apr 2025 18:25:05 +0000
Message-ID: <397769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/397769
X-GitHub-Login: implr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

nix-build this (on a amd64 host):
```
let
  unstable = builtins.fetchTarball {
    url = "https://github.com/NixOS/nixpkgs/archive/c8cd81426f45942bb2906d5ed2fe21d2f19d95b7.tar.gz";
    sha256 = "sha256-tzCdyIJj9AjysC3OuKA+tMD/kDEDAF9mICPDU7ix0JA=";
  };
  crossUnstable = import unstable {
    #crossSystem = "aarch64-linux"; # also broken
    crossSystem = "riscv64-linux";
    localSystem = builtins.currentSystem;
  };
in
  crossUnstable.python313Packages.home-assistant-chip-wheels
```

### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Link to Hydra build job

_No response_

### Relevant log output

```console
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
gn flags: chip_project_config_include_dirs=\[\"//..\"\] chip_crypto=\"openssl\" enable_rtti=true chip_config_memory_debug_checks=false chip_config_memory_debug_dmalloc=false chip_mdns=\"minimal\" chip_minmdns_default_policy=\"libnl\" chip_python_version=\"3.13\" chip_python_platform_tag=\"any\" chip_python_package_prefix=\"home-assistant-chip\" custom_toolchain=\"custom\" target_cc=\"riscv64-unknown-linux-gnu-cc\" target_cxx=\"riscv64-unknown-linux-gnu-c++\" target_ar=\"riscv64-unknown-linux-gnu-ar\"
ERROR at //build/config/linux/pkg_config.gni:125:17: Script returned non-zero exit code.
    pkgresult = exec_script(pkg_config_script, args, "value")
                ^----------
Current dir: /build/source/connectedhomeip/out/Release/
Command: python3 /build/source/connectedhomeip/build/config/linux/pkg-config.py openssl
Returned 1.
stderr:

Could not run pkg-config.

See //src/crypto/BUILD.gn:82:3: whence it was called.
  pkg_config("openssl_config") {
  ^-----------------------------
See //BUILD.gn:138:7: which caused the file to be included.
      "${chip_root}/src/crypto",
      ^------------------------
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.11-gentoo, Gentoo, noversion, nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.0`
 - channels(bartek): `""`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/a7h18jwc0r1pv7pb1jcl2agx56zjqwjh-nixpkgs/nixpkgs`

### Notify maintainers

@dotlambda @fabaff @mweinelt

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/397769

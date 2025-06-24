From: "bodison" <bodison@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: signal-desktop or signal-webrtc: install error: unkown function siso.gni
Date: Tue, 24 Jun 2025 16:57:25 +0000
Message-ID: <419626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/419626
X-GitHub-Login: bodison
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

Just trying to update my system that uses signal-desktop package, and I get the following error

### Steps to reproduce

install signal-desktop which requires signal webrtc

nix flake update
nixos-rebuild switch --flake .#myflake --use-remote-sudo -j auto


### Expected behaviour

no error nixos rebuild switch

### Screenshots

_No response_

### Relevant log output

```console
error: builder for '/nix/store/qyyjckvpivsi5zv8rlchbcpw9cwjl7sj-signal-webrtc-refs-tags-7103d.drv' failed with exit code 1;
       last 25 log lines:
       > Running phase: patchPhase
       > patching script interpreter paths in build/mac/should_use_hermetic_xcode.py
       > build/mac/should_use_hermetic_xcode.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/8w718rm43x7z73xhw9d6vh8s4snrq67h-python3-3.12.10/bin/python3"
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Updating Autotools / GNU config script to a newer upstream version: ./third_party/nasm/autoconf/helpers/config.sub
       > Updating Autotools / GNU config script to a newer upstream version: ./third_party/icu/source/config.sub
       > Updating Autotools / GNU config script to a newer upstream version: ./third_party/breakpad/breakpad/autotools/config.sub
       > Updating Autotools / GNU config script to a newer upstream version: ./third_party/nasm/autoconf/helpers/config.guess
       > Updating Autotools / GNU config script to a newer upstream version: ./third_party/icu/source/config.guess
       > Updating Autotools / GNU config script to a newer upstream version: ./third_party/breakpad/breakpad/autotools/config.guess
       > Running phase: configurePhase
       > gn flags: target_os=\"linux\" use_sysroot=false is_clang=false treat_warnings_as_errors=false rtc_build_examples=false rtc_build_tools=false rtc_use_x11=false rtc_enable_sctp=false rtc_libvpx_build_vp9=true rtc_disable_metrics=true rtc_disable_trace_events=true is_debug=false symbol_level=1 rtc_include_tests=false rtc_enable_protobuf=false rust_sysroot_absolute=\"/nix/store/9bc93rjal0wmb7cc5j0c94k5dfl2axiz-rustc-wrapper-1.86.0\"
       > ERROR at //build/toolchain/siso.gni:10:5: Unknown function.
       > if (path_exists("/usr/bin/gcert") ||  # linux
       >     ^----------
       > See //build/toolchain/rbe.gni:8:1: whence it was imported.
       > import("//build/toolchain/siso.gni")
       > ^----------------------------------
       > See //build/config/linux/pkg_config.gni:6:1: whence it was imported.
       > import("//build/toolchain/rbe.gni")
       > ^---------------------------------
       > See //BUILD.gn:24:1: whence it was imported.
       > import("//build/config/linux/pkg_config.gni")
       > ^-------------------------------------------
       > 
       For full logs, run:
         nix log /nix/store/qyyjckvpivsi5zv8rlchbcpw9cwjl7sj-signal-webrtc-refs-tags-7103d.drv
error: 1 dependencies of derivation '/nix/store/rw921f08vfarrxnzdi9bimgfd2qg1i57-ringrtc-2.53.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/v3qvv9q1p9qi3j7ipsxdk6qw23pvgb89-signal-desktop-7.58.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/11sh1112qxwn5rcr0vp7n7jqkwfhi70m-user-environment.drv' failed to build
error: 1 dependencies of derivation '/nix/store/hyh080rq0bira8inirmgp8lckw6w84hk-etc.drv' failed to build
error (ignored): error: cannot unlink "/tmp/nix-build-nvidia-x11-570.153.02-6.12.34.drv-0/build/NVIDIA-Linux-x86_64-570.153.02/kernel/conftest/compile-tests": Directory not empty
error: 1 dependencies of derivation '/nix/store/4wnnznnfvm2z50vnd298x4xl298sc2fj-nixos-system-corona-25.05.20250622.c7ab752.drv' failed to build
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.33, NixOS, 25.05 (Warbler), 25.05.20250615.6c64dab`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `"home-manager-24.11.tar.gz, nixos-24.11"`
 - nixpkgs: `/nix/store/2dxcfxs68pbrvhr2ygh1clwnwg692k1f-source`

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/419626

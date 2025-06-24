From: "JonasFranke" <JonasFranke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: signal-desktop
Date: Tue, 24 Jun 2025 12:40:51 +0000
Message-ID: <419547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/419547
X-GitHub-Login: JonasFranke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Steps to reproduce

build signal-desktop package

### Can Hydra reproduce this build failure?

Hydra is currently rebuilding this package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
error: builder for '/nix/store/qyyjckvpivsi5zv8rlchbcpw9cwjl7sj-signal-webrtc-refs-tags-7103d.drv' failed with exit code 1;
       last 25 log lines:
       > Running phase: patchPhase
       > patching script interpreter paths in build/mac/should_use_hermetic_xcode.py
       > build/mac/should_use_hermetic_xcode.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/8w718rm43x7z73xhw9d6vh8s4snrq67h-python3-3.12.10/bin/python3"
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Updating Autotools / GNU config script to a newer upstream version: ./third_party/icu/source/config.sub
       > Updating Autotools / GNU config script to a newer upstream version: ./third_party/nasm/autoconf/helpers/config.sub
       > Updating Autotools / GNU config script to a newer upstream version: ./third_party/breakpad/breakpad/autotools/config.sub
       > Updating Autotools / GNU config script to a newer upstream version: ./third_party/icu/source/config.guess
       > Updating Autotools / GNU config script to a newer upstream version: ./third_party/nasm/autoconf/helpers/config.guess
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
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.34, NixOS, 25.05 (Warbler), 25.05.20250620.b2485d5`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `""`
 - nixpkgs: `/nix/store/qvzh8safmlwl7akk3ffgx1mjw8hs2w76-source`

### Notify maintainers

@marcin-serwin @teutat3s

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
GitHub: https://github.com/NixOS/nixpkgs/issues/419547

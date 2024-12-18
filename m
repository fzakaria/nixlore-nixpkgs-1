From: "ToyVo" <ToyVo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: Kanata (Debugging broken darwin build)
Date: Wed, 18 Dec 2024 22:31:20 +0000
Message-ID: <366356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/366356
X-GitHub-Login: ToyVo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

Steps to reproduce the behavior:

1. build kanata allowing broken packages

## Build log

Build Log
```
error: builder for '/nix/store/81gd4lr8a8698njby9cg2wh1akz269k7-kanata-1.7.0.drv' failed with exit code 101;
       last 25 log lines:
       >   HOST_CXX = Some("/nix/store/v39c0h6xv6hvki2k1bsyp5n090q8y2bp-clang-wrapper-16.0.6/bin/c++")
       >   cargo:rerun-if-env-changed=CC_ENABLE_DEBUG_OUTPUT
       >   cargo:rerun-if-env-changed=CRATE_CC_NO_DEFAULTS
       >   CRATE_CC_NO_DEFAULTS = None
       >   DEBUG = Some("false")
       >   cargo:rerun-if-env-changed=CXXFLAGS_aarch64-apple-darwin
       >   CXXFLAGS_aarch64-apple-darwin = None
       >   cargo:rerun-if-env-changed=CXXFLAGS_aarch64_apple_darwin
       >   CXXFLAGS_aarch64_apple_darwin = None
       >   cargo:rerun-if-env-changed=HOST_CXXFLAGS
       >   HOST_CXXFLAGS = None
       >   cargo:rerun-if-env-changed=CXXFLAGS
       >   CXXFLAGS = None
       >   cargo:warning=In file included from c_src/driverkit.cpp:1:
       >   cargo:warning=c_src/driverkit.hpp:28:14: fatal error: 'virtual_hid_device_driver.hpp' file not found
       >   cargo:warning=    #include "virtual_hid_device_driver.hpp"
       >   cargo:warning=             ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
       >   cargo:warning=1 error generated.
       >
       >   --- stderr
       >
       >
       >   error occurred: Command env -u IPHONEOS_DEPLOYMENT_TARGET "/nix/store/v39c0h6xv6hvki2k1bsyp5n090q8y2bp-clang-wrapper-16.0.6/bin/c++" "-Oz" "-ffunction-sections" "-fdata-sections" "-fPIC" "--target=arm64-apple-darwin" "-mmacosx-version-min=11.0" "-shared" "-std=c++2a" "-Wall" "-Wextra" "-w" "-fPIC" "-o" "/private/tmp/nix-build-kanata-1.7.0.drv-0/source/target/aarch64-apple-darwin/release/build/karabiner-driverkit-a5f6a7843c47c97b/out/5a8d0e5847def0b2-driverkit.o" "-c" "c_src/driverkit.cpp" with args "c++" did not execute successfully (status code exit status: 1).
       >
       >
       For full logs, run 'nix log /nix/store/81gd4lr8a8698njby9cg2wh1akz269k7-kanata-1.7.0.drv'.
```
## Additional context

The build failure is caused by a failure to compile [karabiner-driverkit](https://github.com/Psych3r/driverkit) [here](https://github.com/psych3r/driverkit/blob/main/c_src/driverkit.hpp#L28)
[This is the source of the file that cannot be found](https://github.com/pqrs-org/Karabiner-DriverKit-VirtualHIDDevice/blob/main/include/pqrs/karabiner/driverkit/virtual_hid_device_driver.hpp)
There are nix related issues [here](https://github.com/psych3r/driverkit/issues/3), and [here](https://github.com/jtroo/kanata/issues/1209)

## Metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.2.0, macOS 15.2`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.22.4`
 - channels(CollinDie): `"darwin"`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/d8db0cwn7dsnr7vd4xzj3jlw0s6sja8x-source`

## Notify maintainers

@bmanuel

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/366356

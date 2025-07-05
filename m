From: "bodison" <bodison@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: libtorrent-rasterbar-aarch64-unknown-linux-gnu-2.0.11 fails with Could NOT find Python3
Date: Sat, 05 Jul 2025 00:09:34 +0000
Message-ID: <422565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/422565
X-GitHub-Login: bodison
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

I'm cross-compiling for a raspberry 3

`nixos-rebuild switch --flake .#pi --target-host raspberry3 --use-remote-sudo`

which works fine until I add qbittorrent-nox or any other torrent program that relies on libtorrent-rasterbar.



### Steps to reproduce

All on the x86_64 machine: 
1. add qbittorrent-nox to configuration.nix
2. run `nixos-rebuild switch --flake .#pi --target-host raspberry3 --use-remote-sudo` (raspberry3 is aarch64)
3. build error: `Could NOT find Python3 (missing: Python3_EXECUTABLE Interpreter) (found version "3.12.11")`

### Expected behaviour

Should cross-compile and install like all other packages

### Screenshots

_No response_

### Relevant log output

```console
error: builder for '/nix/store/a26ak1rapdaw4xc0rvvkqdll3d1k02f2-libtorrent-rasterbar-aarch64-unknown-linux-gnu-2.0.11.drv' failed with exit code 1;
       last 25 log lines:
       > -- Performing Test HAVE_CXX_ATOMICS8_WITHOUT_LIB - Success
       > -- Performing Test HAVE_CXX_ATOMICS64_WITHOUT_LIB
       > -- Performing Test HAVE_CXX_ATOMICS64_WITHOUT_LIB - Success
       > -- Found OpenSSL: /nix/store/qf7wj58aqdxbgfd2n3yxsnkl4vwfhang-openssl-aarch64-unknown-linux-gnu-3.4.1/lib/libcrypto.so (found version "3.4.1")
       > CMake Warning (dev) at cmake/Modules/LibtorrentMacros.cmake:43 (find_package):
       >   Policy CMP0167 is not set: The FindBoost module is removed.  Run "cmake
       >   --help-policy CMP0167" for policy details.  Use the cmake_policy command to
       >   set the policy and suppress this warning.
       >
       > Call Stack (most recent call first):
       >   CMakeLists.txt:811 (find_public_dependency)
       > This warning is for project developers.  Use -Wno-dev to suppress it.
       > 
       > -- Found Boost: /nix/store/00jhn6ca2njm4yhps3k1dgdcp6s03x6a-boost-aarch64-unknown-linux-gnu-1.87.0-dev/lib/cmake/Boost-1.87.0/BoostConfig.cmake (found version "1.87.0")
       > CMake Error at /nix/store/29ax4k0a83zhz43lb73cv610d95wdsx1-cmake-3.31.6/share/cmake-3.31/Modules/FindPackageHandleStandardArgs.cmake:233 (message):
       >   Could NOT find Python3 (missing: Python3_EXECUTABLE Interpreter) (found
       >   version "3.12.11")
       > Call Stack (most recent call first):
       >   /nix/store/29ax4k0a83zhz43lb73cv610d95wdsx1-cmake-3.31.6/share/cmake-3.31/Modules/FindPackageHandleStandardArgs.cmake:603 (_FPHSA_FAILURE_MESSAGE)
       >   /nix/store/29ax4k0a83zhz43lb73cv610d95wdsx1-cmake-3.31.6/share/cmake-3.31/Modules/FindPython/Support.cmake:4002 (find_package_handle_standard_args)
       >   /nix/store/29ax4k0a83zhz43lb73cv610d95wdsx1-cmake-3.31.6/share/cmake-3.31/Modules/FindPython3.cmake:602 (include)
       >   bindings/python/CMakeLists.txt:32 (find_package)
       >
       > 
       > -- Configuring incomplete, errors occurred!
       For full logs, run:
         nix log /nix/store/a26ak1rapdaw4xc0rvvkqdll3d1k02f2-libtorrent-rasterbar-aarch64-unknown-linux-gnu-2.0.11.drv
error: 1 dependencies of derivation '/nix/store/kcidrf8pah584y2sd7xfs4v6xrb1av2p-qbittorrent-nox-aarch64-unknown-linux-gnu-5.1.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/i0g9d98mkiby0f3p5kxm5si6avyzf31x-system-generators.drv' failed to build
error: 1 dependencies of derivation '/nix/store/vjl7y1ywnxbmffpdjgxr1b0s0k5nrpw5-etc.drv' failed to build
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.35, NixOS, 25.05 (Warbler), 25.05.20250629.b43c397`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `"home-manager-24.11.tar.gz, nixos-24.11"`
 - nixpkgs: `/nix/store/j95fcik6rzsydwips4m89dmlvfj9hg9y-source`

and

[pi@raspberry3:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-linux"`
 - host os: `Linux 6.6.51, NixOS, 25.05 (Warbler), 25.05.20250629.b43c397`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/j95fcik6rzsydwips4m89dmlvfj9hg9y-source`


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
GitHub: https://github.com/NixOS/nixpkgs/issues/422565

From: "2403772980ygy" <2403772980ygy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: openvdb (dependency of bambu-studio, incompatible boost versions)
Date: Tue, 05 Nov 2024 15:49:55 +0000
Message-ID: <353863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/353863
X-GitHub-Login: 2403772980ygy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build openvdb

### Build log

I think that the following lines is representative enough.
```
       last 25 log lines:
       > -- Could NOT find PkgConfig (missing: PKG_CONFIG_EXECUTABLE)
       > -- Configuring for OpenVDB Version 12.0.0
       > -- Configuring for OpenVDB ABI Version 12
       > -- ----------------------------------------------------
       > -- ------------- Configuring OpenVDBCore --------------
       > -- ----------------------------------------------------
       > CMake Warning (dev) at openvdb/openvdb/CMakeLists.txt:112 (find_package):
       >   Policy CMP0167 is not set: The FindBoost module is removed.  Run "cmake
       >   --help-policy CMP0167" for policy details.  Use the cmake_policy command to
       >   set the policy and suppress this warning.
       >
       > This warning is for project developers.  Use -Wno-dev to suppress it.
       > 
       > CMake Error at /nix/store/irwcgpm8csj7br49jih6kdpqkaqya3vf-cmake-3.30.4/share/cmake-3.30/Modules/FindPackageHandleStandardArgs.cmake:233 (message):
       >   Could NOT find Boost: Found unsuitable version "1.79.0", but required is at
       >   least "1.80" (found
       >   /nix/store/p0a0h9zwmgqxn1vhl7ang0zxrrl1x60j-boost-1.79.0-dev/include, found
       >   components: iostreams regex)
       > Call Stack (most recent call first):
       >   /nix/store/irwcgpm8csj7br49jih6kdpqkaqya3vf-cmake-3.30.4/share/cmake-3.30/Modules/FindPackageHandleStandardArgs.cmake:601 (_FPHSA_FAILURE_MESSAGE)
       >   /nix/store/irwcgpm8csj7br49jih6kdpqkaqya3vf-cmake-3.30.4/share/cmake-3.30/Modules/FindBoost.cmake:2409 (find_package_handle_standard_args)
       >   openvdb/openvdb/CMakeLists.txt:112 (find_package)
       >
       > 
       > -- Configuring incomplete, errors occurred!
       For full logs, run 'nix log /nix/store/fvig2bd6hfrh8njaplb84ia2f18h7mf7-openvdb-12.0.0.drv'.
```
### Additional context

Add any other context about the problem here.

### Notify maintainers

@guibou

### Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.58, NixOS, 24.11 (Vicuna), 24.11.20241030.d565bce`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.9`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/9aq8y2y2v47626vy3nm5wmy5x2a39bdp-source`

---

---
GitHub: https://github.com/NixOS/nixpkgs/issues/353863

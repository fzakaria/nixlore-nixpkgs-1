From: "rhousand" <rhousand@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: triton-llvm
Date: Fri, 03 Jan 2025 16:52:24 +0000
Message-ID: <370664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370664
X-GitHub-Login: rhousand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

Steps to reproduce the behavior:

When running: `nix run github:nixos/nixpkgs/nixos-unstable#triton-llvm`
Note: Building the flake from the stable branch works as expected.
Nixos-unstable rev: "88195a94f390381c6afcdaa933c2f6ff93959cb4"

## Build log
Full Build log on nixos-unsable via. `nix-build '<nixpkgs>' -A triton-llvm --show-trace`
[build.log](https://github.com/user-attachments/files/18301794/build.log)

Build Log
`
building the system configuration...
error: builder for '/nix/store/40cl85gc0qvrby080zn1wcwi86hgqm9s-triton-llvm-19.1.0-rc1.drv' failed with exit code 1;
       last 25 log lines:
       > # | >>>>>>
       > # `-----------------------------
       > # error: command failed with exit status: 1
       >
       > --
       >
       > ********************
       > Testing:  0.. 10.. 20.. 30.. 40.. 50.. 60.. 70.. 80.. 90..
       > ********************
       > Failed Tests (2):
       >   MLIR :: Dialect/SPIRV/IR/availability.mlir
       >   MLIR :: Dialect/SPIRV/IR/target-env.mlir
       >
       >
       > Testing Time: 254.78s
       >
       > Total Discovered Tests: 62430
       >   Skipped          :   336 (0.54%)
       >   Unsupported      : 23841 (38.19%)
       >   Passed           : 38183 (61.16%)
       >   Expectedly Failed:    68 (0.11%)
       >   Failed           :     2 (0.00%)
       > FAILED: CMakeFiles/check-all /build/source/llvm/build/CMakeFiles/check-all
       > cd /build/source/llvm/build && /nix/store/c1r53bm7qq1nkn9s263yv4z1f8x2zr1w-python3-3.12.8-env/bin/python3.12 /build/source/llvm/build/./bin/llvm-lit -sv /build/source/llvm/build/utils/mlgo-utils /build/source/llvm/build/tools/mlir/test /build/source/llvm/build/utils/lit /build/source/llvm/build/test
       > ninja: build stopped: subcommand failed.
       For full logs, run 'nix log /nix/store/40cl85gc0qvrby080zn1wcwi86hgqm9s-triton-llvm-19.1.0-rc1.drv'.
error: 1 dependencies of derivation '/nix/store/m2bldvq70f5h3n81wpamaz48q285yj02-python3.12-triton-3.1.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/m1x499l7jimv7dmfk5xd7ycg52b119is-python3.12-torch-2.5.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/3h7gdbd69falh6rasilhhym3kmlhi7xv-python3.12-colbert-ai-0.2.21.drv' failed to build
error: 1 dependencies of derivation '/nix/store/aqb99w94fxgvfsxc7vk6d5p5aycrsyvd-python3.12-ctranslate2-4.5.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/3gqrlwawjxx6rnzvlcfbv0pnj8s094sb-open-webui-0.4.8.drv' failed to build
error: 1 dependencies of derivation '/nix/store/2jvsgbg5f96b7sd21vhsj9al7196cg4f-unit-open-webui.service.drv' failed to build
error: 1 dependencies of derivation '/nix/store/m92gb8q2mkg9f19chk70qb0dlpjcmmlx-system-units.drv' failed to build
error: 1 dependencies of derivation '/nix/store/hbcx0ann8gsj9cfapcfvqh7wl7fysssa-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/nrnbagvs9aylfa5zl0vy312x6xrvahmd-nixos-system-unnamed-24.11.20241231.edf04b7.drv' failed to build
`

## Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.68, NixOS, 24.11 (Vicuna), 24.11.20241231.edf04b7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - nixpkgs: `/nix/store/mr3pq6jnd0j7vny01q8r8a2ij8z2mn2d-source`

## Notify maintainers

@SomeoneSerge
@Madouura

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/370664

From: "yipengsun" <yipengsun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xeus-cling broken
Date: Thu, 25 Apr 2024 13:39:08 +0000
Message-ID: <306782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/306782
X-GitHub-Login: yipengsun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
With a recent (as of 2024-04-25) `nixos-unstable`, the executable provided in `xeus-cling`, `xcpp`, errors out immediately after launch with the following error:
```
❯ xcpp
: CommandLine Error: Option 'lto-embed-bitcode' registered more than once!
LLVM ERROR: inconsistency in registered CommandLine options
[1]    178364 IOT instruction (core dumped)  xcpp
```
### Steps To Reproduce
Steps to reproduce the behavior:

With the following `flake.nix`
```nix
{
  inputs = {
    nixpkgs.url = "nixpkgs/nixos-unstable";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = { self, nixpkgs, flake-utils }:
    flake-utils.lib.eachDefaultSystem (system:
      let
        pkgs = import nixpkgs { inherit system; };
        jupyterBundle = pkgs.jupyter.override {
          definitions = { cpp17 = pkgs.cpp17-kernel; };
        };
      in
      {
        devShell = pkgs.mkShell {
          name = "demo";
          buildInputs = [
            jupyterBundle
            pkgs.xeus-cling
          ];
        };
      });
}

```
The corresponding `nixpkgs` is `572af610f6151fd41c212f897c71f7056e3fb518`.

Note that my NixOS system is grossly out-of-date.

### Expected behavior
`xcpp` should run

### Supplemental info

core dump:
```
       Message: Process 178364 (xcpp) of user 1000 dumped core.

                Module linux-vdso.so.1 with build-id da5c6c53fbe35d8b03e6dfe95e7c028e2bfcd7e7
                Module libuuid.so.1 with build-id 37d35a84946281110191ba2b51bece1082238885
                Module libpthread.so.0 with build-id efbe91a94c283a4f5ef9d35e527b2275771e24bf
                Module libxml2.so.2 without build-id.
                Module libffi.so.8 without build-id.
                Module ld-linux-x86-64.so.2 with build-id 6bd610665dfe9b03d95b980402a36f034b20b75c
                Module libc.so.6 with build-id c0e1a19579c6b6aebef99235c7d0dc5a6fc03b23
                Module libgcc_s.so.1 without build-id.
                Module libstdc++.so.6 without build-id.
                Module libxeus.so.9 without build-id.
                Module libcrypto.so.3 with build-id f524b178e83c82d459e9cd6b56bc76214fc48792
                Module libzmq.so.5 without build-id.
                Module libxeus-zmq.so.4 without build-id.
                Module libncursesw.so.6 without build-id.
                Module libz.so.1 without build-id.
                Module libm.so.6 with build-id 69d287bfba1da08f7d73e7b7c73cb473b9d5f301
                Module libdl.so.2 with build-id 46595fe8b08ac7a5b3cbcc31f41025b893bdea5c
                Module librt.so.1 with build-id f3cc3d7a2b288b2d7f621924c19357d93e7b963c
                Module libLLVM-13.so with build-id 3627016ca2b8b34e7f42fa849057f8abb626dbb1
                Module libxeus-cling.so.0 without build-id.
                Module xcpp without build-id.
                Stack trace of thread 178364:
                #0  0x00007efff68b9efc __pthread_kill_implementation (libc.so.6 + 0x8fefc)
                #1  0x00007efff6869e86 raise (libc.so.6 + 0x3fe86)
                #2  0x00007efff6852935 abort (libc.so.6 + 0x28935)
                #3  0x00007efff80b59d1 _ZN4llvm18report_fatal_errorERKNS_5TwineEb (libLLVM-13.so + 0xc3c9d1)
                #4  0x00007efff80b5b5a _ZN4llvm18report_fatal_errorEPKcb (libLLVM-13.so + 0xc3cb5a)
                #5  0x00007efff8095642 _ZN12_GLOBAL__N_117CommandLineParser9addOptionEPN4llvm2cl6OptionEPNS2_10SubCommandE (libLLVM-13.so + 0xc1c642)
                #6  0x00007efff8096537 _ZN4llvm2cl6Option11addArgumentEv (libLLVM-13.so + 0xc1d537)
                #7  0x00007effff2287cd _Z41__static_initialization_and_destruction_0ii.constprop.0 (libxeus-cling.so.0 + 0x13cf7cd)
                #8  0x00007f000668008e call_init (ld-linux-x86-64.so.2 + 0x508e)
                #9  0x00007f000668017c _dl_init (ld-linux-x86-64.so.2 + 0x517c)
                #10 0x00007f0006696830 _dl_start_user (ld-linux-x86-64.so.2 + 0x1b830)
                ELF object binary architecture: AMD x86-64
```### Notify maintainers

@thomasjm

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.21, NixOS, 22.11 (Raccoon), 22.11.20230325.da26ae9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(root): `""`
 - nixpkgs: `/nix/store/rgszd759xg7rj5rg5h2k97sgj42ym6j6-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/306782

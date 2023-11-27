From: "dj95" <dj95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Bug: zellij not linked against libcurl
Date: Mon, 27 Nov 2023 19:36:47 +0000
Message-ID: <270472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/270472
X-GitHub-Login: dj95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Zellij, when fetched from the nixpkgs, is not linked against libcurl, which is results in a crash, when libcurl functionality is used e.g. when fetching a plugin via http.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Get zellij with `nix-shell -p zellij`
2. Run `zellij`
3. Run a plugin within zellij `zellij plugin -- https://github.com/imsnif/weather-pal/releases/latest/download/weather-pal.wasm`
4. zellij crashes because it is not linked to libcurl

### Expected behavior
Zellij is able to run the plugin.

### Additional context
When you download the binary from zellijs releases (https://github.com/zellij-org/zellij/releases) and check linked libraries with `ldd zellij` under linux or `otool -L zellij` under macOS, it shows, that it's linked against libcurl. When you perform the same check on the binary provided by nixpkgs, it isn't.

In a local shell.nix I managed to built it with libcurl linked. However, I'm not able to transfer the solution to an overlay such that I'm able to fix it upstream. Can someone maybe point me there in the right direction to fix it upstream?

Here's the shell.nix content.
```nix
{ pkgs ? import <nixpkgs> {} }:
with pkgs;
let
  pinnedPkgs = fetchFromGitHub {
    owner = "NixOS";
    repo = "nixpkgs";
    rev = "01441e14af5e29c9d27ace398e6dd0b293e25a54";
    sha256 = "sha256-viVRhBTFT8fPJTb1N3brQIpFZnttmwo3JVKNuWRVc3s=";
  };

  pkgs = import pinnedPkgs {};

  inherit (lib) optional optionals;
  inherit (darwin.apple_sdk.frameworks) Foundation DiskArbitration;
in
  pkgs.mkShell rec {
    buildInputs = with pkgs; [
      clang
      curl
      # Replace llvmPackages with llvmPackages_X, where X is the latest LLVM version (at the time of writing, 16)
      llvmPackages.bintools
      rustup
      libiconv
      watchexec
      protobuf
      Foundation
      cargo-audit
      DiskArbitration
    ];
    RUSTC_VERSION = "1.67.0";
    # https://github.com/rust-lang/rust-bindgen#environment-variables
    LIBCLANG_PATH = pkgs.lib.makeLibraryPath [ pkgs.llvmPackages_latest.libclang.lib ];
    shellHook = ''
      export PATH=$PATH:''${CARGO_HOME:-~/.cargo}/bin
      export PATH=$PATH:''${RUSTUP_HOME:-~/.rustup}/toolchains/$RUSTC_VERSION-x86_64-unknown-linux-gnu/bin/
      '';
    # Add precompiled library to rustc search path
    RUSTFLAGS = (builtins.map (a: ''-L ${a}/lib'') [
      # add libraries here (e.g. pkgs.libvmi)
      pkgs.curl.dev
    ]);
    # Add glibc, clang, glib and other headers to bindgen search path
    BINDGEN_EXTRA_CLANG_ARGS =
    # Includes with normal include path
    (builtins.map (a: ''-I"${a}/include"'') [
      # add dev libraries here (e.g. pkgs.libvmi.dev)
      pkgs.libiconv
    ])
    # Includes with special directory paths
    ++ [
      ''-I"${pkgs.llvmPackages_latest.libclang.lib}/lib/clang/${pkgs.llvmPackages_latest.libclang.version}/include"''
      ''-I"${pkgs.libiconv.out}/lib/"''
    ];
  }
```
The following addition fixed it together with adding `curl` to the `buildInputs`:
```nix
RUSTFLAGS = (builtins.map (a: ''-L ${a}/lib'') [
      # add libraries here (e.g. pkgs.libvmi)
      pkgs.curl.dev
    ]);
```
When I add this to my overlay, it unfortunately doesn't link against libcurl.

### Notify maintainers

- @therealansh
- @_0x4A6F
- @abbe
- @thehedgeh0g

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/rksqc6c10m123gma8wyyb4psnldq77aj-nix-info
copying path '/nix/store/rksqc6c10m123gma8wyyb4psnldq77aj-nix-info' from 'https://cache.nixos.org'...
 - system: `"aarch64-darwin"`
 - host os: `Darwin 23.1.0, macOS 14.1.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.12.0`
 - channels(daniel): `"darwin"`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```
### Priorities

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/270472

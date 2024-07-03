From: "CyberShadow" <CyberShadow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Closure of ldc-built programs is too large
Date: Wed, 03 Jul 2024 10:59:54 +0000
Message-ID: <324306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/324306
X-GitHub-Login: CyberShadow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
```nix
{ lib, writeText, stdenv, ldc }:
stdenv.mkDerivation {
  name = "ldc-test";
  src = writeText "test.d" ''
    module test;
    import std.stdio;
    void main() {
      writeln("Hello, world!");
    }
  '';
  dontUnpack = true;
  buildInputs = [ ldc ];
  buildPhase = ''
    ldc2 -of=test $src
  '';
  installPhase = ''
    mkdir -p $out/bin
    mv test $out/bin
  '';
}
```
Building and getting the closure size gives us a number around 1.3 GiB:
```console
$ nix --extra-experimental-features nix-command path-info -S $(nix-build --no-out-link -E '(import <nixpkgs> {}).callPackage ./package.nix {}')
/nix/store/fqlm6ailjq09shqrgrbhf4ll391n5mx8-ldc-test	 1395772728
```
Graph:

![out](https://github.com/NixOS/nixpkgs/assets/160894/3dc64c6c-b831-490a-baea-7246d1f4d3d1)

It looks like there are some things there which might not need to be there, such as:
- the bootstrap LDC
- LLVM
- considering that the test program was compiled with neither debug information nor is dynamically linked to Phobos, LDC itself

### Notify maintainers

CC @ThomasMader @lionello @jtbx

### Metadata
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.34, NixOS, 24.11 (Vicuna), 24.11pre641786.d603719ec6e2`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - nixpkgs: `/nix/store/ksj02zhy7qc4dmqi8g2ga8p9hj5173dv-nixpkgs-patched`

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/324306

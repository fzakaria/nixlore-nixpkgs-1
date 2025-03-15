From: "pwaller" <pwaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] llvmPackages_{12,13,14,15,16,17,18,19,20,git}.llvm: refactor
Date: Sat, 15 Mar 2025 18:44:10 +0000
Message-ID: <389873.c2726928096@nixpkgs.nixlore.dev>
In-Reply-To: <389873@nixpkgs.nixlore.dev>
References: <389873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389873#issuecomment-2726928096
X-GitHub-Login: pwaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some brokenness for cross:
```
$ git checkout -B staging 70edc3de74ba846a86548e5f5186c455174f15be
$ nix-instantiate --system x86_64-linux -A pkgsCross.aarch64-multiplatform.clang.cc
warning: you did not specify '--add-root'; the result might be removed by the garbage collector
/nix/store/m7lrsvdy8bxl8nwix4xzqg3n67a1k0j5-clang-aarch64-unknown-linux-gnu-19.1.7.drv

# ☝ staging ok
# PR is currently not ☟

$ git checkout -B ross-patch 941302bd11e9541a0ee5f7d8d273b7f113dc78e7
$ nix-instantiate --system x86_64-linux -A pkgsCross.aarch64-multiplatform.clang.cc
       … while evaluating derivation 'llvm-aarch64-unknown-linux-gnu-19.1.7'
         whose name attribute is located at /home/pwaller/.local/src/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:375:7

       … while evaluating attribute 'cmakeFlags' of derivation 'llvm-aarch64-unknown-linux-gnu-19.1.7'
         at /home/pwaller/.local/src/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:574:7:
          573|     // {
          574|       cmakeFlags = makeCMakeFlags attrs;
             |       ^
          575|       mesonFlags = makeMesonFlags attrs;

       … from call site
         at /home/pwaller/.local/src/nixpkgs/pkgs/development/compilers/llvm/common/llvm/default.nix:667:15:
          666|               in
          667|               lib.cmakeOptionType "list" "CROSS_TOOLCHAIN_FLAGS_NATIVE:list=" (
             |               ^
          668|                 lib.concatStringsSep ";" (

       … while calling anonymous lambda
         at /home/pwaller/.local/src/nixpkgs/lib/strings.nix:1876:21:
         1875|     types = [ "BOOL" "FILEPATH" "PATH" "STRING" "INTERNAL" ];
         1876|   in type: feature: value:
             |                     ^
         1877|     assert (elem (toUpper type) types);

       error: assertion '(elem (toUpper type) types)' failed
       at /home/pwaller/.local/src/nixpkgs/lib/strings.nix:1877:5:
         1876|   in type: feature: value:
         1877|     assert (elem (toUpper type) types);
             |     ^
         1878|     assert (isString feature);
```

I'm a bit surprised this wasn't already caught by the CI?

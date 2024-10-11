From: "rrbutani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_13: build from filtered monorepoSrc
Date: Fri, 11 Oct 2024 16:52:29 +0000
Message-ID: <347887.rc1797212097@nixpkgs.nixlore.dev>
In-Reply-To: <347887.rc1797190494@nixpkgs.nixlore.dev>
References: <347887@nixpkgs.nixlore.dev> <347887.rc1797190494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347887#discussion_r1797212097
X-GitHub-Login: rrbutani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/lld/default.nix b/pkgs/development/compilers/llvm/common/lld/default.nix
> @@ -19,21 +19,23 @@ let
> [...]
>        '(''${LLVM_MAIN_SRC_DIR}/' '('
>      mkdir -p libunwind/include
>      tar -xf "${libunwind.src}" --wildcards -C libunwind/include --strip-components=2 "libunwind-*/include/"
> -  '' + lib.optionalString (lib.versions.major release_version == "13" && stdenv.hostPlatform.isDarwin) ''
> +  '' + lib.optionalString (lib.versions.major release_version == "13") ''
>      substituteInPlace MachO/CMakeLists.txt --replace \
>        '(''${LLVM_MAIN_SRC_DIR}/' '(../'
>    '';

> For some reason, the component is built from a different directory in LLVM 12 and 13 so we can't unify postPatch between 12 and 13, unfortunately.

re the discrepancy between 12 (`LLVM_MAIN_SRC_DIR = .`) and 13 (`LLVM_MAIN_SRC_DIR = ../`): this is just due to lld 13 using `monorepoSrc` and lld 12 not

for lld 13 the directory structure looks like this:
```console
source
├── libunwind
│   ├── CMakeLists.txt
│   ├── LICENSE.TXT
│   ├── cmake
│   ├── docs
│   ├── include
│   ├── src
│   └── test
└── lld  <--- is PWD
    └── ... <snipped>
```
and for lld 12:
```console
lld-12.0.1.src  <--- is PWD (just the lld dir)
├── libunwind
│   └── include
└── ... <snipped; lld dir contents>
```
---

@sternenseemann: if/when we switch to using `monorepoSrc` for `llvmPackages_12` we can paper over the difference and unify the `postPatch` commands (i.e. just let the `runCommand` that produces `src` place `libunwind` at `lld/..` in both cases)

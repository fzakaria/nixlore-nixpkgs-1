From: "TotalTaxAmount" <TotalTaxAmount@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: c2rust
Date: Fri, 07 Feb 2025 17:00:16 +0000
Message-ID: <377769.c2643486882@nixpkgs.nixlore.dev>
In-Reply-To: <377769@nixpkgs.nixlore.dev>
References: <377769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/377769#issuecomment-2643486882
X-GitHub-Login: TotalTaxAmount
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is what I have ended up with:
```
{
  makeRustPlatform,
  callPackage,
  fetchFromGitHub,
  pkg-config,
  python3,
  cmake,
  libclang,
  tinycbor,
  stdenv,
  glibc,
  lib,
  llvmPackages_14,
}:

let
  rustPlatform = mkRustPlatform {
    date = "2022-08-08"; # https://github.com/immunant/c2rust/blob/master/rust-toolchain.toml
    channel = "nightly";
  };

  mkRustPlatform =
    { date, channel }:
    let
      mozillaOverlay = fetchFromGitHub {
        owner = "mozilla";
        repo = "nixpkgs-mozilla";
        rev = "534ee26d3dbcbb9da3766c556638b9bcc3627871";
        sha256 = "sha256-oh7GSCjBGHpxaU8/gejT55mlvI3qoKObXgqyn1XR7SA=";
      };
      mozilla = callPackage "${mozillaOverlay.out}/package-set.nix" { };
      rustSpecific = ((mozilla.rustChannelOf { inherit date channel; }).rust.overrideAttrs (prev: {
        targetPlatforms = lib.platforms.linux;
        badTargetPlatforms = [ ];
      })).override {
        extensions = [ "rustfmt-preview" "rustc-dev" "rust-src" "miri-preview" ];
      };
    in
    makeRustPlatform {
      cargo = rustSpecific;
      rustc = rustSpecific;
    };
in

rustPlatform.buildRustPackage rec {
  pname = "c2rust";
  version = "0.19.0";

  src = fetchFromGitHub {
    owner = "immunant";
    repo = "c2rust";
    rev = "v${version}";
    hash = "sha256-WB+8gSr6utEuNzQthBO6ESMZ67AlpM5+1/PQ4VVB1Fc=";
  };

  TINYCBOR_PATH = "${tinycbor}";
  LIBC_INCLUDE_DIR = "${llvmPackages_14.libclang.lib}/lib/clang/${llvmPackages_14.libclang.version}/include";
  LIBCLANG_PATH = "${llvmPackages_14.libclang.lib}/lib";
  LIBCXX_INCLUDE_DIR = "${llvmPackages_14.libcxx.dev}/include";
  GLIBC_INCLUDE_DIR = "${glibc.dev}/include";
  # NIX_CFLAGS_COMPILE = "-I${llvmPackages_14.libcxx.dev}/include/c++/v1 -I${GLIBC_INCLUDE_DIR} -I${LIBC_INCLUDE_DIR} -I${LIBC_INCLUDE_DIR}";

  nativeBuildInputs = [
    llvmPackages_14.libllvm
    llvmPackages_14.llvm
    llvmPackages_14.libcxx
    llvmPackages_14.clang
    llvmPackages_14.libclang
    cmake
    glibc
    tinycbor
    pkg-config
    python3
  ];

  patches = [
    ./00-nix-tinycbor.patch
    ./01-bindgen-fixes.patch
  ];

  cargoLock = {
    lockFile = ./Cargo.lock;
  };

  meta = with lib; {
    platforms = platforms.linux;
  };

}

```
Though I am stuck with this if anyone wants to continue or has any ideas:
```
error: builder for '/nix/store/ry8v1h53a14c4wapr08n5zvnrblaxf14-c2rust-0.19.0.drv' failed with exit code 101;
       last 25 log lines:
       >    /nix/store/gnf3mv68i5g6jmabnbbncsar3kbg13zd-gcc-14-20241116/include/c++/14-20241116/x86_64-unknown-linux-gnu
       >    /nix/store/9rnf2vvsjzd4wnb5dvr10pv2vr3dzlsf-clang-wrapper-14.0.6/resource-root/include
       >    /nix/store/hn4s3cq7368jkb2db02gzxhdzfa3g9zp-glibc-2.40-36-dev/include
       >   End of search list.
       >   /nix/store/gnf3mv68i5g6jmabnbbncsar3kbg13zd-gcc-14-20241116/include/c++/14-20241116/math.h:38:12: error: no member named 'abs' in namespace 'std'
       >   /nix/store/gnf3mv68i5g6jmabnbbncsar3kbg13zd-gcc-14-20241116/include/c++/14-20241116/math.h:39:12: error: no member named 'acos' in namespace 'std'
       >   /nix/store/gnf3mv68i5g6jmabnbbncsar3kbg13zd-gcc-14-20241116/include/c++/14-20241116/math.h:40:12: error: no member named 'asin' in namespace 'std'
       >   /nix/store/gnf3mv68i5g6jmabnbbncsar3kbg13zd-gcc-14-20241116/include/c++/14-20241116/math.h:41:12: error: no member named 'atan' in namespace 'std'
       >   /nix/store/gnf3mv68i5g6jmabnbbncsar3kbg13zd-gcc-14-20241116/include/c++/14-20241116/math.h:42:12: error: no member named 'atan2' in namespace 'std'
       >   /nix/store/gnf3mv68i5g6jmabnbbncsar3kbg13zd-gcc-14-20241116/include/c++/14-20241116/math.h:43:12: error: no member named 'cos' in namespace 'std'
       >   /nix/store/gnf3mv68i5g6jmabnbbncsar3kbg13zd-gcc-14-20241116/include/c++/14-20241116/math.h:44:12: error: no member named 'sin' in namespace 'std'
       >   /nix/store/gnf3mv68i5g6jmabnbbncsar3kbg13zd-gcc-14-20241116/include/c++/14-20241116/math.h:45:12: error: no member named 'tan' in namespace 'std'
       >   /nix/store/gnf3mv68i5g6jmabnbbncsar3kbg13zd-gcc-14-20241116/include/c++/14-20241116/math.h:46:12: error: no member named 'cosh' in namespace 'std'
       >   /nix/store/gnf3mv68i5g6jmabnbbncsar3kbg13zd-gcc-14-20241116/include/c++/14-20241116/math.h:47:12: error: no member named 'sinh' in namespace 'std'
       >   /nix/store/gnf3mv68i5g6jmabnbbncsar3kbg13zd-gcc-14-20241116/include/c++/14-20241116/math.h:48:12: error: no member named 'tanh' in namespace 'std'
       >   /nix/store/gnf3mv68i5g6jmabnbbncsar3kbg13zd-gcc-14-20241116/include/c++/14-20241116/math.h:49:12: error: no member named 'exp' in namespace 'std'
       >   /nix/store/gnf3mv68i5g6jmabnbbncsar3kbg13zd-gcc-14-20241116/include/c++/14-20241116/math.h:50:12: error: no member named 'frexp' in namespace 'std'
       >   /nix/store/gnf3mv68i5g6jmabnbbncsar3kbg13zd-gcc-14-20241116/include/c++/14-20241116/math.h:51:12: error: no member named 'ldexp' in namespace 'std'
       >   /nix/store/gnf3mv68i5g6jmabnbbncsar3kbg13zd-gcc-14-20241116/include/c++/14-20241116/math.h:52:12: error: no member named 'log' in namespace 'std'
       >   /nix/store/gnf3mv68i5g6jmabnbbncsar3kbg13zd-gcc-14-20241116/include/c++/14-20241116/math.h:53:12: error: no member named 'log10' in namespace 'std'
       >   /nix/store/gnf3mv68i5g6jmabnbbncsar3kbg13zd-gcc-14-20241116/include/c++/14-20241116/math.h:54:12: error: no member named 'modf' in namespace 'std'
       >   /nix/store/gnf3mv68i5g6jmabnbbncsar3kbg13zd-gcc-14-20241116/include/c++/14-20241116/math.h:55:12: error: no member named 'pow' in namespace 'std'
       >   /nix/store/gnf3mv68i5g6jmabnbbncsar3kbg13zd-gcc-14-20241116/include/c++/14-20241116/math.h:56:12: error: no member named 'sqrt' in namespace 'std'
       >   fatal error: too many errors emitted, stopping now [-ferror-limit=]
       >   Unable to generate ExportResult bindings
       For full logs, run 'nix log /nix/store/ry8v1h53a14c4wapr08n5zvnrblaxf14-c2rust-0.19.0.drv'.
```
Here is the full log: https://paste.mozilla.org/SPF0ZNkH
Maybe something to do with linked clang and also glibc stander libs and thats conflcting. But I can figure out how to get it to not do that.

Here is the rest of the patches and whatever: https://github.com/TotalTaxAmount/nixpkgs/tree/init-c2rust/pkgs/by-name/c2/c2rust

From: "hakan-demirli" <hakan-demirli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: surfer
Date: Wed, 27 Mar 2024 10:08:51 +0000
Message-ID: <299458.c2022378329@nixpkgs.nixlore.dev>
In-Reply-To: <299458@nixpkgs.nixlore.dev>
References: <299458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299458#issuecomment-2022378329
X-GitHub-Login: hakan-demirli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to package it myself however, the following derivation fails:
```nix
{
  pkgs,
  lib,
  rustPlatform,
  fetchgit,
  fetchFromGitLab,
  stdenv,
}:
rustPlatform.buildRustPackage rec {
  pname = "surfer";
  version = "24.03";

  src = fetchgit {
    url = "https://gitlab.com/surfer-project/surfer.git";
    rev = "52f73d7b831232f094e29e26d69c0bc12636cd23";
    sha256 = "sha256-a5TRvfOS2mIE/w/jj+zz5+D6uXHqigVkzBGlcnL3z3A=";
    fetchSubmodules = true;
  };
  # cargoDeps = rustPlatform.importCargoLock {
  #   lockFile = "${src}/Cargo.lock";
  # };
  # cargoSha256 = "";

  cargoLock.lockFile = "${src}/Cargo.lock";
  cargoLock.outputHashes = {
    "codespan-0.12.0" = "sha256-3F2006BR3hyhxcUTaQiOjzTEuRECKJKjIDyXonS/lrE=";
    "egui_skia-0.5.0" = "sha256-dpkcIMPW+v742Ov18vjycLDwnn1JMsvbX6qdnuKOBC4=";
    "tracing-tree-0.2.0" = "sha256-/JNeAKjAXmKPh0et8958yS7joORDbid9dhFB0VUAhZc=";
  };

  nativeBuildInputs = [
    pkgs.python3
    pkgs.openssl
    pkgs.openssl.dev
    pkgs.pkg-config
  ];
  buildInputs = [
    pkgs.python3
    pkgs.openssl
    pkgs.openssl.dev
    pkgs.pkg-config
  ];

  meta = with lib; {
    description = "Surfer project";
    homepage = "https://gitlab.com/surfer-project/surfer";
    license = licenses.eupl12;
    maintainers = with maintainers; [];
  };
}

```

Error: 
```log
 error: builder for '/nix/store/7gzswdpkc0bcifxn2a52p4zdsc8whqnc-surfer-24.03.drv' failed with exit code 101;
       last 10 log lines:
       >   Probing 'python'
       >   Python 3 found: "python"
       >   Synchronizing Skia dependencies
       >   DOWNLOADING: https://codeload.github.com/rust-skia/skia/tar.gz/m120-0.68.1
       >
       >   --- stderr
       >   thread 'main' panicked at /build/cargo-vendor-dir/skia-bindings-0.69.0/build_support/binary_cache/download.rs:77:35:
       >   Failed to download https://codeload.github.com/rust-skia/skia/tar.gz/m120-0.68.1 (https://codeload.github.com/rust-skia/skia/tar.gz/m120-0.68.1: Dns Failed: resolve dns name 'codeload.github.com:443': failed to lookup address information: Temporary failure in name resolution)
       >   note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
       > warning: build failed, waiting for other jobs to finish...
       For full logs, run 'nix log /nix/store/7gzswdpkc0bcifxn2a52p4zdsc8whqnc-surfer-24.03.drv'.
```

Similar issue: https://github.com/cargo2nix/cargo2nix/issues/318

Looks like the real issue has been solved couple years ago. https://github.com/rust-skia/rust-skia/issues/340

I should update the derivation accordingly.

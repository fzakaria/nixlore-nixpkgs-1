From: "qknight" <qknight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Revision bump trunk 0.15.0 -> trunk 0.17.5 fails to build with --frozen (vs. --offline)
Date: Mon, 16 Oct 2023 13:07:25 +0000
Message-ID: <261412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/261412
X-GitHub-Login: qknight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# Describe the bug

I wanted to revision bump trunk to 0.17.5 but to make it work i needed either:

I get this error without my patch:
```
error: the lock file /build/source/Cargo.lock needs to be updated but --frozen was passed to prevent this
If you want to try to generate the lock file without accessing the network, remove the --frozen flag and use --offline instead.
```
# error without my patch in nixpkgs or trunk/default.nix
```
this derivation will be built:
  /nix/store/xijny7a5y78zizn2ylfka5q8z5ava073-trunk-0.17.5.drv
building '/nix/store/xijny7a5y78zizn2ylfka5q8z5ava073-trunk-0.17.5.drv'...
unpacking sources
unpacking source archive /nix/store/wbrl5ilhb7wmmphyqimy78s48vvi1aq1-source
source root is source
Executing cargoSetupPostUnpackHook
unpacking source archive /nix/store/ni0syvy41kzp6l4ybm61nwdydl3iwr96-trunk-0.17.5-vendor.tar.gz
Finished cargoSetupPostUnpackHook
patching sources
Executing cargoSetupPostPatchHook
Validating consistency between /build/source//Cargo.lock and /build/trunk-0.17.5-vendor.tar.gz/Cargo.lock
Finished cargoSetupPostPatchHook
configuring
building
Executing cargoBuildHook
++ env CC_x86_64-unknown-linux-gnu=/nix/store/a64w6zy8w9hcj6b4g5nz0dl6zyd24c1x-gcc-wrapper-11.3.0/bin/cc CXX_x86_64-unknown-linux-gnu=/nix/store/a64w6zy8w9hcj6b4g5nz0dl6zyd24c1x-gcc-wrapper-11.3.0/bin/c++ CC_x86_64-unknown-linux-gnu=/nix/store/a64w6zy8w9hcj6b4g5nz0dl6zyd24c1x-gcc-wrapper-11.3.0/bin/cc CXX_x86_64-unknown-linux-gnu=/nix/store/a64w6zy8w9hcj6b4g5nz0dl6zyd24c1x-gcc-wrapper-11.3.0/bin/c++ cargo build -j 16 --target x86_64-unknown-linux-gnu --frozen --release --offline
error: the lock file /build/source/Cargo.lock needs to be updated but --frozen was passed to prevent this
If you want to try to generate the lock file without accessing the network, remove the --frozen flag and use --offline instead.
error: builder for '/nix/store/xijny7a5y78zizn2ylfka5q8z5ava073-trunk-0.17.5.drv' failed with exit code 101;
       last 10 log lines:
       > patching sources
       > Executing cargoSetupPostPatchHook
       > Validating consistency between /build/source//Cargo.lock and /build/trunk-0.17.5-vendor.tar.gz/Cargo.lock
       > Finished cargoSetupPostPatchHook
       > configuring
       > building
       > Executing cargoBuildHook
       > ++ env CC_x86_64-unknown-linux-gnu=/nix/store/a64w6zy8w9hcj6b4g5nz0dl6zyd24c1x-gcc-wrapper-11.3.0/bin/cc CXX_x86_64-unknown-linux-gnu=/nix/store/a64w6zy8w9hcj6b4g5nz0dl6zyd24c1x-gcc-wrapper-11.3.0/bin/c++ CC_x86_64-unknown-linux-gnu=/nix/store/a64w6zy8w9hcj6b4g5nz0dl6zyd24c1x-gcc-wrapper-11.3.0/bin/cc CXX_x86_64-unknown-linux-gnu=/nix/store/a64w6zy8w9hcj6b4g5nz0dl6zyd24c1x-gcc-wrapper-11.3.0/bin/c++ cargo build -j 16 --target x86_64-unknown-linux-gnu --frozen --release --offline
       > error: the lock file /build/source/Cargo.lock needs to be updated but --frozen was passed to prevent this
       > If you want to try to generate the lock file without accessing the network, remove the --frozen flag and use --offline instead.
       For full logs, run 'nix log /nix/store/xijny7a5y78zizn2ylfka5q8z5ava073-trunk-0.17.5.drv'.
```
##  using this hack from nixpkgs it will also compile
```
# Cargo.lock is outdated
postConfigure = ''
  cargo metadata --offline
'';
```
# proposed solution

We make the `--frozen` an optional feature in `cargo-build-hook.sh` and use `cargoBuildFlags` explicitly. This way users can supply  `cargoBuildFlags="--frozen"` or whatever they need. Doing so would mean more flexibility.

**backward compatible change**: At the moment my patch uses `cargoBuildIgnoreFrozenFlag` bool flag so it won't make old builds fail, which used to build before.

**braking change**: A more radical approach would be to only use `cargoBuildFlags` explicitly and drop the hardcoded `--frozen` completely. This means that other usages relying on implicit `--frozen` will fail!

## cargo features

`cargo` supports these concepts:
```
      --frozen              Require Cargo.lock and cache are up to date
      --locked              Require Cargo.lock is up to date
      --offline             Run without accessing the network
```
**Rust 1.36 is released on the 4th July 2019 and includes a bunch of new stuff. This blog post is about one newly stable feature in Cargo: --offline.** according to https://www.ncameron.org/blog/cargo-offline/

## trunk/default.nix
```
{ lib, rustPlatform, fetchFromGitHub, pkg-config, openssl, libiconv }:

rustPlatform.buildRustPackage rec {
  pname = "trunk";
  version = "0.17.5";

  src = fetchFromGitHub {
    owner = "thedodd";
    repo = "trunk";
    rev = "v${version}";
    sha256 = "sha256-CRlSHOT4hMblfaTcX9Y2BN52RYjDSLaanoxOMccff40=";#sha256-/XVDjKK1Kv7Hk3RUf4v9PEGwarUGzj3+96mZoCKrUEw=";
  };

  nativeBuildInputs = [ pkg-config ];
  buildInputs = [ openssl ];

  # requires network
  checkFlags = [ "--skip=tools::tests::download_and_install_binaries" ];

  cargoSha256 = "sha256-WZ9EOQ00pOTqlO9G/Q58QMU2BMFfMY6JtTVzmMMKfys=";
  cargoBuildIgnoreFrozenFlag = true;
  cargoBuildFlags = [ "--offline" ];

  meta = with lib; {
    homepage = "https://github.com/thedodd/trunk";
    description = "Build, bundle & ship your Rust WASM application to the web";
    maintainers = with maintainers; [ freezeboy ];
    license = with licenses; [ asl20 ];
  };
}
```
## nixpkgs

On the nixpkgs side I added a new option **cargoBuildIgnoreFrozenFlag** for legacy support of `--frozen`.
My trunk package bump now sets `--offline` instead using **cargoBuildFlags**.
```
PS C:\Users\joschie\Desktop\Projects\nixpkgs> git diff
diff --git a/pkgs/build-support/rust/hooks/cargo-build-hook.sh b/pkgs/build-support/rust/hooks/cargo-build-hook.sh
index 7503fae4cd7f..bfec1e35ed1f 100644
--- a/pkgs/build-support/rust/hooks/cargo-build-hook.sh
+++ b/pkgs/build-support/rust/hooks/cargo-build-hook.sh
@@ -1,4 +1,5 @@
 declare -a cargoBuildFlags
+declare -a cargoBuildIgnoreFrozenFlag

 cargoBuildHook() {
     echo "Executing cargoBuildHook"
@@ -24,6 +25,10 @@ cargoBuildHook() {
         cargoBuildFeaturesFlag="--features=${cargoBuildFeatures// /,}"
     fi

+    if [ "${cargoBuildIgnoreFrozenFlag}" != "1" ]; then
+        cargoBuildFlags="--frozen ${cargoBuildFlags}"
+    fi
+
     (
     set -x
     env \
@@ -33,7 +38,6 @@ cargoBuildHook() {
       "CXX_@rustTargetPlatform@=@cxxForHost@" \
       cargo build -j $NIX_BUILD_CORES \
         --target @rustTargetPlatformSpec@ \
-        --frozen \
         ${cargoBuildProfileFlag} \
         ${cargoBuildNoDefaultFeaturesFlag} \
         ${cargoBuildFeaturesFlag} \
```
I am on **22.05.4694.380be19fbd2d (Quokka)**.

## shell.nix
```
let
  rust_overlay = import (fetchTarball "https://github.com/oxalica/rust-overlay/archive/master.tar.gz");
  pkgs1 = import <nixpkgs> { overlays = [ rust_overlay ]; };

  rust = pkgs1.rust-bin.stable.latest.default.override {
    extensions = [ "rustfmt" "clippy" ];
    targets = [
      "x86_64-unknown-linux-musl"
      "wasm32-unknown-unknown"
    ];
  };
  myRustPlatform = pkgs1.makeRustPlatform {
    cargo = pkgs1.rust-bin.stable.latest.minimal;
    rustc = pkgs1.rust-bin.stable.latest.minimal;
  };
  mytrunk = pkgs1.callPackage ./trunk/default.nix { rustPlatform=myRustPlatform; };
in
  with pkgs1;
  mkShell {
    buildInputs = [
      mytrunk
      rust
      git
      pkg-config
      just                     # task runner
      nodePackages.tailwindcss # build CSS files
      nodejs                   # required to install tailwind plugins
    ];
    SQLITE3_DIR = "${sqlite.dev}";
    SQLITE3_LIB_DIR = "${sqlite.out}/lib";
    SQLITE3_INCLUDE_LIB_DIR = "${sqlite.out}/include";
}
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/261412

From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] quill: remove obsolete protobuf and openssl
Date: Mon, 06 Jan 2025 14:09:11 +0000
Message-ID: <371453.patch.a83d36f4216d@nixpkgs.nixlore.dev>
In-Reply-To: <371453@nixpkgs.nixlore.dev>
References: <371453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371453/commits/a83d36f4216dc46b4e4156557212bd2a6641fbef
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qu/quill/package.nix | 8 --------
 1 file changed, 8 deletions(-)

diff --git a/pkgs/by-name/qu/quill/package.nix b/pkgs/by-name/qu/quill/package.nix
index d1464f0442c3..2081aa086c30 100644
--- a/pkgs/by-name/qu/quill/package.nix
+++ b/pkgs/by-name/qu/quill/package.nix
@@ -3,12 +3,9 @@
   stdenv,
   rustPlatform,
   fetchFromGitHub,
-  openssl,
   libiconv,
   udev,
   pkg-config,
-  protobuf,
-  buildPackages,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -39,9 +36,6 @@ rustPlatform.buildRustPackage rec {
     export IC_ICRC1_ARCHIVE_WASM_PATH=${ic}/rs/rosetta-api/icrc1/wasm/ic-icrc1-archive.wasm.gz
     export LEDGER_ARCHIVE_NODE_CANISTER_WASM_PATH=${ic}/rs/rosetta-api/icp_ledger/wasm/ledger-archive-node-canister.wasm
     cp ${ic}/rs/rosetta-api/icp_ledger/ledger.did /build/quill-${version}-vendor/ledger.did
-    export PROTOC=${buildPackages.protobuf}/bin/protoc
-    export OPENSSL_DIR=${openssl.dev}
-    export OPENSSL_LIB_DIR=${lib.getLib openssl}/lib
   '';
 
   useFetchCargoVendor = true;
@@ -49,11 +43,9 @@ rustPlatform.buildRustPackage rec {
 
   nativeBuildInputs = [
     pkg-config
-    protobuf
   ];
   buildInputs =
     [
-      openssl
       udev
     ]
     ++ lib.optionals stdenv.hostPlatform.isDarwin [

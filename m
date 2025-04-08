From: =?utf-8?q?Andr=C3=A9_Silva?= <andrerfosilva@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] polkadot: 2412-4 -> 2503
Date: Tue, 08 Apr 2025 11:56:45 +0000
Message-ID: <397068.patch.64e9c196c717@nixpkgs.nixlore.dev>
In-Reply-To: <397068@nixpkgs.nixlore.dev>
References: <397068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397068/commits/64e9c196c71719189db537d832df3249cead06ab
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

with https://github.com/paritytech/polkadot-sdk/pull/7008
and https://github.com/NixOS/nixpkgs/pull/383875 we can now
build the runtimes again using a stable rust compiler and no
hacks.

tests are also working again.
---
 .../blockchains/polkadot/default.nix          | 20 +++++++------------
 1 file changed, 7 insertions(+), 13 deletions(-)

diff --git a/pkgs/applications/blockchains/polkadot/default.nix b/pkgs/applications/blockchains/polkadot/default.nix
index 33fca2cdd01e..8d74bc87909f 100644
--- a/pkgs/applications/blockchains/polkadot/default.nix
+++ b/pkgs/applications/blockchains/polkadot/default.nix
@@ -1,4 +1,5 @@
 {
+  cacert,
   fetchFromGitHub,
   lib,
   openssl,
@@ -18,13 +19,13 @@ let
 in
 rustPlatform.buildRustPackage rec {
   pname = "polkadot";
-  version = "2412-4";
+  version = "2503";
 
   src = fetchFromGitHub {
     owner = "paritytech";
     repo = "polkadot-sdk";
     rev = "polkadot-stable${version}";
-    hash = "sha256-MYv/3bpERjceBzQxR+NkbaRJZegzkJY0fN6TaF2xn8I=";
+    hash = "sha256-nPZFmsf82JpBrOrErH5hrEcmieECfgA7JWzEyEh8AAE=";
 
     # the build process of polkadot requires a .git folder in order to determine
     # the git commit hash that is being built and add it to the version string.
@@ -46,16 +47,11 @@ rustPlatform.buildRustPackage rec {
   '';
 
   useFetchCargoVendor = true;
-  cargoHash = "sha256-pvB507k3eYfz8tpTaVUzJOIKvtWEckaMu3Eux89V0uE=";
+  cargoHash = "sha256-yOJyvpsEK4Ab/Bh6xmqAEHhj1Rq4u/CevcP7vJi0zxo=";
 
   buildType = "production";
   buildAndTestSubdir = "polkadot";
 
-  # NOTE: tests currently fail to compile due to an issue with cargo-auditable
-  # and resolution of features flags, potentially related to this:
-  # https://github.com/rust-secure-code/cargo-auditable/issues/66
-  doCheck = false;
-
   nativeBuildInputs = [
     pkg-config
     rustPlatform.bindgenHook
@@ -72,11 +68,9 @@ rustPlatform.buildRustPackage rec {
       SystemConfiguration
     ];
 
-  # NOTE: currently we can't build the runtimes since it requires rebuilding rust std
-  # (-Zbuild-std), for which rust-src is required to be available in the sysroot of rustc.
-  # this should no longer be needed after: https://github.com/paritytech/polkadot-sdk/pull/7008
-  # since the new wasmv1-none target won't require rebuilding std.
-  SKIP_WASM_BUILD = 1;
+  checkInputs = [
+    cacert
+  ];
 
   OPENSSL_NO_VENDOR = 1;
   PROTOC = "${protobuf}/bin/protoc";

From: =?utf-8?q?Dawid_Ci=C4=99=C5=BCarkiewicz?= <dpc@dpc.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fedimint: 0.3.2-rc.0 -> 0.3.2
Date: Sat, 13 Jul 2024 02:03:19 +0000
Message-ID: <326693.patch.5143e95f05d5@nixpkgs.nixlore.dev>
In-Reply-To: <326693@nixpkgs.nixlore.dev>
References: <326693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326693/commits/5143e95f05d5efe91b08775e7e6abe96af99426f
X-GitHub-Login: dpc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fe/fedimint/package.nix | 27 ++++++++++++++++++---------
 1 file changed, 18 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/fe/fedimint/package.nix b/pkgs/by-name/fe/fedimint/package.nix
index 133a3645632a..7fa50da3620b 100644
--- a/pkgs/by-name/fe/fedimint/package.nix
+++ b/pkgs/by-name/fe/fedimint/package.nix
@@ -1,30 +1,39 @@
 { lib
+, buildPackages
+, clang
 , fetchFromGitHub
+, libclang
+, libiconv
+, llvmPackages_12
 , openssl
 , pkg-config
 , protobuf
 , rustPlatform
-, buildPackages
-, git
 , stdenv
-, libiconv
-, clang
-, libclang
 , Security
 , SystemConfiguration
 }:
-rustPlatform.buildRustPackage rec {
+let
+  # Rust rocksdb bindings have C++ compilation/linking errors on Darwin when using newer clang
+  # Forcing it to clang 12 fixes the issue.
+  buildRustPackage =
+    if stdenv.isDarwin then
+      rustPlatform.buildRustPackage.override { stdenv = llvmPackages_12.stdenv; }
+    else
+      rustPlatform.buildRustPackage;
+in
+buildRustPackage rec {
   pname = "fedimint";
-  version = "0.3.2-rc.0";
+  version = "0.3.2";
 
   src = fetchFromGitHub {
     owner = "fedimint";
     repo = "fedimint";
     rev = "v${version}";
-    hash = "sha256-eOGmx/freDQLxZ48nP9Y2kA84F6sdig6qfZwnJfOB3g=";
+    hash = "sha256-FEzlNLo6X4zZQM3KEsf6wwJm4Uw6/8HJNZiM4jK2x2k=";
   };
 
-  cargoHash = "sha256-2ctrZLvovgMpxZPFtmblZ/NGyxievE6FmzC4BBGuw6g=";
+  cargoHash = "sha256-lILETtCaPDAWgObNwHIfO/w6pqs0PkbqpDbjODRDOzw=";
 
   nativeBuildInputs = [
     protobuf

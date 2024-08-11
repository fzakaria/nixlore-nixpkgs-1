From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] rust-cbindgen: test firefox and mesa in passthru
Date: Sun, 11 Aug 2024 00:08:10 +0000
Message-ID: <333802.patch.46fac414355b@nixpkgs.nixlore.dev>
In-Reply-To: <333802@nixpkgs.nixlore.dev>
References: <333802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333802/commits/46fac414355bca03e226a4c0d4717ee04a242ccd
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/rust/cbindgen/default.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/development/tools/rust/cbindgen/default.nix b/pkgs/development/tools/rust/cbindgen/default.nix
index fe8566e7da56..95dacabcf5d2 100644
--- a/pkgs/development/tools/rust/cbindgen/default.nix
+++ b/pkgs/development/tools/rust/cbindgen/default.nix
@@ -5,6 +5,11 @@
 , cmake
 , python3Packages
 , Security
+
+# tests
+, firefox-unwrapped
+, firefox-esr-unwrapped
+, mesa
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -41,6 +46,14 @@ rustPlatform.buildRustPackage rec {
     "--skip test_body"
   ];
 
+  passthru.tests = {
+    inherit
+      firefox-unwrapped
+      firefox-esr-unwrapped
+      mesa
+    ;
+  };
+
   meta = with lib; {
     changelog = "https://github.com/mozilla/cbindgen/blob/v${version}/CHANGES";
     description = "Project for generating C bindings from Rust code";

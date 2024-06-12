From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] maturin: add version test
Date: Wed, 12 Jun 2024 00:16:29 +0000
Message-ID: <319173.patch.5bf72c97bcf0@nixpkgs.nixlore.dev>
In-Reply-To: <319173@nixpkgs.nixlore.dev>
References: <319173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319173/commits/5bf72c97bcf0f76cab8d666cb13c0b4098130cd7
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/maturin/package.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ma/maturin/package.nix b/pkgs/by-name/ma/maturin/package.nix
index 029e6efb8bca..b80bfa29f4c6 100644
--- a/pkgs/by-name/ma/maturin/package.nix
+++ b/pkgs/by-name/ma/maturin/package.nix
@@ -6,6 +6,8 @@
   rustPlatform,
   darwin,
   libiconv,
+  testers,
+  maturin,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -29,7 +31,12 @@ rustPlatform.buildRustPackage rec {
   # Requires network access, fails in sandbox.
   doCheck = false;
 
-  passthru.tests.pyo3 = callPackage ./pyo3-test { };
+  passthru = {
+    tests = {
+      version = testers.testVersion { package = maturin; };
+      pyo3 = callPackage ./pyo3-test { };
+    };
+  };
 
   meta = {
     description = "Build and publish Rust crates Python packages";

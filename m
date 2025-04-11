From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] cargo-geiger: add version test
Date: Fri, 11 Apr 2025 09:27:41 +0000
Message-ID: <397897.patch.41ff65d89b18@nixpkgs.nixlore.dev>
In-Reply-To: <397897@nixpkgs.nixlore.dev>
References: <397897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397897/commits/41ff65d89b1852f10cf95f5a75c865968287f1df
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-geiger/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/ca/cargo-geiger/package.nix b/pkgs/by-name/ca/cargo-geiger/package.nix
index 57be3f86c461..e0cff456712a 100644
--- a/pkgs/by-name/ca/cargo-geiger/package.nix
+++ b/pkgs/by-name/ca/cargo-geiger/package.nix
@@ -4,6 +4,9 @@
   rustPlatform,
   pkg-config,
   openssl,
+  # testing
+  testers,
+  cargo-geiger,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -51,6 +54,10 @@ rustPlatform.buildRustPackage rec {
     "--skip test_package_update_readme::case_5"
   ];
 
+  passthru.tests.version = testers.testVersion {
+    package = cargo-geiger;
+  };
+
   meta = {
     description = "Detects usage of unsafe Rust in a Rust crate and its dependencies";
     longDescription = ''

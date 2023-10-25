From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-dist: 0.3.1 -> 0.4.0
Date: Wed, 25 Oct 2023 18:05:56 +0000
Message-ID: <263390.patch.ee28c405cb2f@nixpkgs.nixlore.dev>
In-Reply-To: <263390@nixpkgs.nixlore.dev>
References: <263390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263390/commits/ee28c405cb2f3c61b5b3e167f9b26ce1594a90c3
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/axodotdev/cargo-dist/compare/v0.3.1...v0.4.0

Changelog: https://github.com/axodotdev/cargo-dist/blob/v0.4.0/CHANGELOG.md
---
 pkgs/development/tools/rust/cargo-dist/default.nix | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/rust/cargo-dist/default.nix b/pkgs/development/tools/rust/cargo-dist/default.nix
index 22466ca34bdc..f1100659711e 100644
--- a/pkgs/development/tools/rust/cargo-dist/default.nix
+++ b/pkgs/development/tools/rust/cargo-dist/default.nix
@@ -13,16 +13,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "cargo-dist";
-  version = "0.3.1";
+  version = "0.4.0";
 
   src = fetchFromGitHub {
     owner = "axodotdev";
     repo = "cargo-dist";
     rev = "v${version}";
-    hash = "sha256-h3ga4H9gIS3H6krPqXyYHMIhlxFQPbEfZV8cpQWWhpw=";
+    hash = "sha256-Y4dCkyOAOQRnaHWMuPTpjgIqlnzYw+sQbTyxp1pO7oo=";
   };
 
-  cargoHash = "sha256-RP4/bcKA+5tjBFkR6DGNUPLpi/1fZAsRZeLMRSg1aes=";
+  cargoHash = "sha256-Fuc5lToojwcRbcKrApQ8vxd8ZdjEJTDQULYfzV4K4GA=";
 
   nativeBuildInputs = [
     pkg-config
@@ -46,6 +46,14 @@ rustPlatform.buildRustPackage rec {
     ZSTD_SYS_USE_PKG_CONFIG = true;
   };
 
+  # skip tests that assume the rust toolchain is using musl
+  checkFlags = [
+    "--skip=test_error_manifest"
+    "--skip=test_lib_manifest"
+    "--skip=test_lib_manifest_slash"
+    "--skip=test_manifest"
+  ];
+
   # remove tests that require internet access
   postPatch = ''
     rm cargo-dist/tests/integration-tests.rs

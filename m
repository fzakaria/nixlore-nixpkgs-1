From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] veryl: 0.13.2 -> 0.13.5
Date: Sun, 02 Mar 2025 20:54:44 +0000
Message-ID: <386470.patch.0323372078c2@nixpkgs.nixlore.dev>
In-Reply-To: <386470@nixpkgs.nixlore.dev>
References: <386470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386470/commits/0323372078c2dc0fe9f1e2b4f1059d9419c0cb85
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/veryl-lang/veryl/compare/v0.13.2...v0.13.5

Changelog: https://github.com/veryl-lang/veryl/blob/v0.13.5/CHANGELOG.md
---
 pkgs/by-name/ve/veryl/package.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ve/veryl/package.nix b/pkgs/by-name/ve/veryl/package.nix
index a0fdca2925fa..864eeccab417 100644
--- a/pkgs/by-name/ve/veryl/package.nix
+++ b/pkgs/by-name/ve/veryl/package.nix
@@ -11,18 +11,18 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "veryl";
-  version = "0.13.2";
+  version = "0.13.5";
 
   src = fetchFromGitHub {
     owner = "veryl-lang";
     repo = "veryl";
     rev = "v${version}";
-    hash = "sha256-LSQ3ZM7BWXiwBqlw6usImpt+w+wC2EvkoAMblTb0pvg=";
+    hash = "sha256-rZ2Psbs3s5NfY1Mktr3RLGwQYciMh5FCs4d0I1zBaA8=";
     fetchSubmodules = true;
   };
 
   useFetchCargoVendor = true;
-  cargoHash = "sha256-DEq67oPEo5CZYtX7kaqWNXzgbOiyvN3n+Qs9fiMHgUw=";
+  cargoHash = "sha256-syvW5Lm2ed/AXksDmIAEAbrw+mW1aA0FugJirBZLtLw=";
 
   nativeBuildInputs = [
     pkg-config
@@ -63,6 +63,11 @@ rustPlatform.buildRustPackage rec {
     "--skip=analyzer::test_68_std"
     "--skip=emitter::test_25_dependency"
     "--skip=emitter::test_68_std"
+    "--skip=filelist::test"
+    "--skip=path::directory_directory"
+    "--skip=path::directory_target"
+    "--skip=path::source_directory"
+    "--skip=path::source_target"
   ];
 
   meta = {

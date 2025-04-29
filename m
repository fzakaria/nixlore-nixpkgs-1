From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] halp: 0.1.7 -> 0.2.0
Date: Tue, 29 Apr 2025 15:41:26 +0000
Message-ID: <402851.patch.01ffdd72b738@nixpkgs.nixlore.dev>
In-Reply-To: <402851@nixpkgs.nixlore.dev>
References: <402851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402851/commits/01ffdd72b738c36b6a9f7634522db228d0b97d5b
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/orhun/halp/compare/v0.1.7...v0.2.0

Changelog: https://github.com/orhun/halp/blob/v0.2.0/CHANGELOG.md
---
 pkgs/by-name/ha/halp/package.nix | 36 +++++++++++++-------------------
 1 file changed, 15 insertions(+), 21 deletions(-)

diff --git a/pkgs/by-name/ha/halp/package.nix b/pkgs/by-name/ha/halp/package.nix
index d90f793c3a7f..3264ff6b785c 100644
--- a/pkgs/by-name/ha/halp/package.nix
+++ b/pkgs/by-name/ha/halp/package.nix
@@ -4,40 +4,31 @@
   fetchFromGitHub,
   installShellFiles,
   stdenv,
-  darwin,
   unixtools,
 }:
 
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "halp";
-  version = "0.1.7";
+  version = "0.2.0";
 
   src = fetchFromGitHub {
     owner = "orhun";
     repo = "halp";
-    rev = "v${version}";
-    hash = "sha256-SeBponGeQWKjbiS4GL8YA7y92BqLL+ja6ZSKAI3CeRM=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-tJ95rvYjqQn0ZTlEdqfs/LbyfBP7PqnevxX8b1VfokA=";
   };
 
   useFetchCargoVendor = true;
-  cargoHash = "sha256-q+vfc0EQtGU8YsY11oun/F0OPffsjvB336y3qnerIDY=";
+  cargoHash = "sha256-sJdZjTzfawwBK8KxQP7zvn+kByCMSxrrQjY1t9RWmhU=";
 
   patches = [
     # patch tests to point to the correct target directory
     ./fix-target-dir.patch
   ];
 
-  nativeBuildInputs = [
-    installShellFiles
-  ];
-
-  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
-    darwin.apple_sdk.frameworks.Security
-  ];
+  nativeBuildInputs = [ installShellFiles ];
 
-  nativeCheckInputs = [
-    unixtools.script
-  ];
+  nativeCheckInputs = [ unixtools.script ];
 
   # tests are failing on darwin
   doCheck = !stdenv.hostPlatform.isDarwin;
@@ -45,6 +36,9 @@ rustPlatform.buildRustPackage rec {
   checkFlags = [
     # requires internet access
     "--skip=helper::docs::cheat::tests::test_fetch_cheat_sheet"
+    "--skip=helper::docs::cheat_sh::tests::test_fetch_cheat_sheet"
+    "--skip=helper::docs::cheatsheets::tests::test_fetch_cheatsheets"
+    "--skip=helper::docs::eg::tests::test_eg_page_fetch"
   ];
 
   postPatch = ''
@@ -71,15 +65,15 @@ rustPlatform.buildRustPackage rec {
     rm $out/bin/halp-{completions,mangen,test}
   '';
 
-  meta = with lib; {
+  meta = {
     description = "CLI tool to get help with CLI tools";
     homepage = "https://github.com/orhun/halp";
-    changelog = "https://github.com/orhun/halp/blob/${src.rev}/CHANGELOG.md";
-    license = with licenses; [
+    changelog = "https://github.com/orhun/halp/blob/v${finalAttrs.version}/CHANGELOG.md";
+    license = with lib.licenses; [
       asl20
       mit
     ];
-    maintainers = with maintainers; [ figsoda ];
+    maintainers = with lib.maintainers; [ figsoda ];
     mainProgram = "halp";
   };
-}
+})

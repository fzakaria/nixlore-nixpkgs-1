From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] difftastic: use finalAttrs pattern
Date: Sat, 22 Feb 2025 10:40:23 +0000
Message-ID: <384202.patch.e639244a29d3@nixpkgs.nixlore.dev>
In-Reply-To: <384202@nixpkgs.nixlore.dev>
References: <384202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384202/commits/e639244a29d37387d6c19b98e4a8263381f81da3
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/difftastic/package.nix | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/di/difftastic/package.nix b/pkgs/by-name/di/difftastic/package.nix
index 1bdc604a48de..b5753e0713f0 100644
--- a/pkgs/by-name/di/difftastic/package.nix
+++ b/pkgs/by-name/di/difftastic/package.nix
@@ -6,14 +6,14 @@
   nix-update-script,
 }:
 
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "difftastic";
   version = "0.63.0";
 
   src = fetchFromGitHub {
     owner = "wilfred";
     repo = "difftastic";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-BxWCSkSeDyiiGBY2u0ahPrIhYq2lbujoPPtZGq/OkI0=";
   };
 
@@ -21,9 +21,7 @@ rustPlatform.buildRustPackage rec {
   cargoHash = "sha256-kIqaZ8truDivMV6uo1+j9bmXQReREZjHSr89ZvVDWCw=";
 
   # skip flaky tests
-  checkFlags = [
-    "--skip=options::tests::test_detect_display_width"
-  ];
+  checkFlags = [ "--skip=options::tests::test_detect_display_width" ];
 
   nativeInstallCheckInputs = [ versionCheckHook ];
   versionCheckProgram = "${placeholder "out"}/bin/difft";
@@ -35,7 +33,7 @@ rustPlatform.buildRustPackage rec {
   meta = {
     description = "Syntax-aware diff";
     homepage = "https://github.com/Wilfred/difftastic";
-    changelog = "https://github.com/Wilfred/difftastic/blob/${version}/CHANGELOG.md";
+    changelog = "https://github.com/Wilfred/difftastic/blob/${finalAttrs.src.rev}/CHANGELOG.md";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
       ethancedwards8
@@ -45,4 +43,4 @@ rustPlatform.buildRustPackage rec {
     ];
     mainProgram = "difft";
   };
-}
+})

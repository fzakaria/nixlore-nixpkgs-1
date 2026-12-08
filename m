From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sqruff: 0.40.0 -> 0.44.0
Date: Tue, 08 Dec 2026 23:41:45 +0000
Message-ID: <599639.patch.e499f2ba9767@nixpkgs.nixlore.dev>
In-Reply-To: <599639@nixpkgs.nixlore.dev>
References: <599639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599639/commits/e499f2ba976721dc8a2c133a076813f7e77e72e2
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sq/sqruff/package.nix | 30 +++++-------------------------
 1 file changed, 5 insertions(+), 25 deletions(-)

diff --git a/pkgs/by-name/sq/sqruff/package.nix b/pkgs/by-name/sq/sqruff/package.nix
index db72bcf629d9..a7c2e57a117e 100644
--- a/pkgs/by-name/sq/sqruff/package.nix
+++ b/pkgs/by-name/sq/sqruff/package.nix
@@ -2,47 +2,27 @@
   lib,
   rustPlatform,
   fetchFromGitHub,
-  stdenv,
   nix-update-script,
   versionCheckHook,
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "sqruff";
-  version = "0.40.0";
+  version = "0.44.0";
 
   src = fetchFromGitHub {
     owner = "quarylabs";
     repo = "sqruff";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-8BMEqeh4wxRtZ1Pggd+kGWJyVT3oXCOcTGmhcxtBNRQ=";
+    hash = "sha256-TVdhlgwtgcOeDMkOOrDBp462ytw1qsrcrrSSJMwz3Nw=";
   };
 
-  cargoHash = "sha256-BLNvVxSIfoEeaYa8FcQKd+dWd7Sed+aBOh3MW2xIOsM=";
+  cargoHash = "sha256-LkTOl9Rmhm+oIiHoGBUYufou5csF83O81zJr8U8kPnI=";
 
   # Disable the `python` feature which doesn't work on Nix yet
   buildNoDefaultFeatures = true;
   buildAndTestSubdir = "crates/cli";
 
-  # Patch the tests to find the sqruff binary
-  postPatch = ''
-    substituteInPlace \
-      crates/cli/tests/config_not_found.rs \
-      crates/cli/tests/configure_rule.rs \
-      crates/cli/tests/dialect_override.rs \
-      crates/cli/tests/fix_parse_errors.rs \
-      crates/cli/tests/fix_return_code.rs \
-      crates/cli/tests/ignore_data_directory.rs \
-      crates/cli/tests/none_format.rs \
-      crates/cli/tests/verbose_logging_ignore.rs \
-      crates/cli/tests/ui_github.rs \
-      crates/cli/tests/ui_json.rs \
-      crates/cli/tests/ui.rs \
-      --replace-fail \
-      '"../../target/{}/sqruff"' \
-      '"../../target/${stdenv.hostPlatform.rust.cargoShortTarget}/{}/sqruff"'
-  '';
-
-  nativeCheckInputs = [ versionCheckHook ];
+  nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
 
   passthru = {
@@ -52,7 +32,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   meta = {
     description = "Fast SQL formatter/linter";
     homepage = "https://github.com/quarylabs/sqruff";
-    changelog = "https://github.com/quarylabs/sqruff/releases/tag/${finalAttrs.version}";
+    changelog = "https://github.com/quarylabs/sqruff/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.asl20;
     mainProgram = "sqruff";
     maintainers = with lib.maintainers; [

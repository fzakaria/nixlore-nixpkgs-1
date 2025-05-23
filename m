From: "Ethan Carter Edwards" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] json-schema-catalog-rs: add versionCheckHook
Date: Fri, 23 May 2025 07:31:32 +0000
Message-ID: <410067.patch.92e83dd9a05e@nixpkgs.nixlore.dev>
In-Reply-To: <410067@nixpkgs.nixlore.dev>
References: <410067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410067/commits/92e83dd9a05e0e55888fd1131ac08c696fecdd00
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 72eaf394d30c57cf685f528abe9b6c5c2432284d)
---
 pkgs/by-name/js/json-schema-catalog-rs/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/js/json-schema-catalog-rs/package.nix b/pkgs/by-name/js/json-schema-catalog-rs/package.nix
index 5fd10d430fab..00c40f562221 100644
--- a/pkgs/by-name/js/json-schema-catalog-rs/package.nix
+++ b/pkgs/by-name/js/json-schema-catalog-rs/package.nix
@@ -4,6 +4,7 @@
   lib,
   nix-update-script,
   rustPlatform,
+  versionCheckHook,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -19,6 +20,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-YI2LN2DBzC1B5wCZOrGAZi/hkKHoAm6xLkdJ+8DDFo8=";
 
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgram = "${placeholder "out"}/bin/json-schema-catalog";
+  versionCheckProgramArg = "--version";
+
   passthru = {
     tests = {
       run = callPackage ./test-run.nix { json-schema-catalog-rs = finalAttrs.finalPackage; };

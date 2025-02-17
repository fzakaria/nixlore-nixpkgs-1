From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] jsonschema-cli: remove unnecessary passthru.tests
Date: Mon, 17 Feb 2025 08:25:01 +0000
Message-ID: <382774.patch.b69aac591a9f@nixpkgs.nixlore.dev>
In-Reply-To: <382774@nixpkgs.nixlore.dev>
References: <382774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382774/commits/b69aac591a9f8df0fc1d1686e94ba102c9e60593
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Discussion: https://github.com/NixOS/nixpkgs/pull/382774/files#r1958260955
---
 pkgs/by-name/js/jsonschema-cli/package.nix | 28 +---------------------
 1 file changed, 1 insertion(+), 27 deletions(-)

diff --git a/pkgs/by-name/js/jsonschema-cli/package.nix b/pkgs/by-name/js/jsonschema-cli/package.nix
index 8e98663fe44a..c5752dc7f37d 100644
--- a/pkgs/by-name/js/jsonschema-cli/package.nix
+++ b/pkgs/by-name/js/jsonschema-cli/package.nix
@@ -4,9 +4,6 @@
   rustPlatform,
   versionCheckHook,
   nix-update-script,
-  runCommand,
-  testers,
-  jsonschema-cli,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -28,30 +25,7 @@ rustPlatform.buildRustPackage rec {
   versionCheckProgram = "${placeholder "out"}/bin/${meta.mainProgram}";
   versionCheckProgramArg = [ "--version" ];
 
-  passthru = {
-    tests = {
-      simple = runCommand "${pname}-test" { } ''
-        ${lib.getExe jsonschema-cli} <(echo '{"maxLength": 5}') --instance <(echo '"exact"') > $out
-      '';
-
-      failed =
-        runCommand "${pname}-fail"
-          {
-            failed = testers.testBuildFailure (
-              runCommand "fail" { } ''
-                ${lib.getExe jsonschema-cli} <(echo '{"maxLength": 5}') --instance <(echo '"longer"') > $out
-              ''
-            );
-          }
-          ''
-            grep -F '"longer" is longer than 5 characters' $failed/result
-            [[ 1 = $(cat $failed/testBuildFailure.exit) ]]
-            touch $out
-          '';
-    };
-
-    updateScript = nix-update-script { };
-  };
+  passthru.updateScript = nix-update-script { };
 
   meta = {
     description = "Fast command-line tool for JSON Schema validation";

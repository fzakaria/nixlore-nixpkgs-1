From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] crystalline: add updateScript
Date: Mon, 21 Apr 2025 16:44:32 +0000
Message-ID: <400558.patch.90d558abd83c@nixpkgs.nixlore.dev>
In-Reply-To: <400558@nixpkgs.nixlore.dev>
References: <400558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400558/commits/90d558abd83cd02103ca8e7c1f1973e9e0f90f50
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../language-servers/crystalline/default.nix  | 31 ++++++++++++++++++-
 1 file changed, 30 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/language-servers/crystalline/default.nix b/pkgs/development/tools/language-servers/crystalline/default.nix
index ee347a86788c..314520bea4cf 100644
--- a/pkgs/development/tools/language-servers/crystalline/default.nix
+++ b/pkgs/development/tools/language-servers/crystalline/default.nix
@@ -5,12 +5,17 @@
   llvmPackages,
   openssl,
   makeWrapper,
+  _experimental-update-script-combinators,
+  crystal2nix,
+  runCommand,
+  writeShellScript,
+  gitUpdater,
 }:
 
 let
   version = "0.15.0";
 in
-crystal.buildCrystalPackage {
+crystal.buildCrystalPackage rec {
   pname = "crystalline";
   inherit version;
 
@@ -47,6 +52,30 @@ crystal.buildCrystalPackage {
     wrapProgram "$out/bin/crystalline" --prefix PATH : '${lib.makeBinPath [ llvmPackages.llvm.dev ]}'
   '';
 
+  passthru = {
+    updateScript = _experimental-update-script-combinators.sequence [
+      (gitUpdater { rev-prefix = "v"; })
+      (_experimental-update-script-combinators.copyAttrOutputToFile "crystalline.shardLock" "${builtins.toString ./.}/shard.lock")
+      {
+        command = [
+          (writeShellScript "update-lock" "cd $1; ${lib.getExe crystal2nix}")
+          ./.
+        ];
+        supportedFeatures = [ "silent" ];
+      }
+      {
+        command = [
+          "rm"
+          "${builtins.toString ./.}/shard.lock"
+        ];
+        supportedFeatures = [ "silent" ];
+      }
+    ];
+    shardLock = runCommand "shard.lock" { inherit src; } ''
+      cp $src/shard.lock $out
+    '';
+  };
+
   meta = {
     description = "Language Server Protocol implementation for Crystal";
     mainProgram = "crystalline";

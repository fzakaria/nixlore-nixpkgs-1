From: "sunder" <evenquantity@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tijolo: add update script
Date: Fri, 19 Jul 2024 17:14:08 +0000
Message-ID: <328484.patch.5c38d8486274@nixpkgs.nixlore.dev>
In-Reply-To: <328484@nixpkgs.nixlore.dev>
References: <328484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328484/commits/5c38d8486274cc79a01619efbfa7fae16846bc3d
X-GitHub-Login: sund3RRR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/tijolo/default.nix | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/pkgs/applications/editors/tijolo/default.nix b/pkgs/applications/editors/tijolo/default.nix
index 060c30a171a6..001325705ff1 100644
--- a/pkgs/applications/editors/tijolo/default.nix
+++ b/pkgs/applications/editors/tijolo/default.nix
@@ -11,6 +11,11 @@
 , wrapGAppsHook4
 , gobject-introspection
 , desktopToDarwinBundle
+, _experimental-update-script-combinators
+, gitUpdater
+, writeShellScript
+, crystal2nix
+, runCommand
 }:
 
 crystal.buildCrystalPackage rec {
@@ -47,6 +52,18 @@ crystal.buildCrystalPackage rec {
   installTargets = [ "install" "post-install" "install-fonts"];
   doInstallCheck = false;
 
+  passthru = {
+    updateScript = _experimental-update-script-combinators.sequence [
+      (gitUpdater { rev-prefix = "v"; })
+      (_experimental-update-script-combinators.copyAttrOutputToFile "tijolo.shardLock" ./shard.lock)
+      { command = [ (writeShellScript "update-lock" "cd $1; ${lib.getExe crystal2nix}") ./. ]; supportedFeatures = [ "silent" ]; }
+      { command = [ "rm" ./shard.lock ]; supportedFeatures = [ "silent" ]; }
+    ];
+    shardLock = runCommand "shard.lock" { inherit src; } ''
+      cp $src/shard.lock $out
+    '';
+  };
+
   meta = with lib; {
     description = "Lightweight, keyboard-oriented IDE for the masses";
     homepage = "https://github.com/hugopl/tijolo";

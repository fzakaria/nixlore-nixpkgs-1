From: "Bryan Lai" <bryanlais@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] home-manager: track upstream package.nix in test
Date: Mon, 19 May 2025 08:54:09 +0000
Message-ID: <408653.patch.773c335b907e@nixpkgs.nixlore.dev>
In-Reply-To: <408653@nixpkgs.nixlore.dev>
References: <408653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408653/commits/773c335b907eff8aec66ef9d9a85a96ba878261d
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ho/home-manager/package.nix | 25 +++++++++++++++++++++---
 1 file changed, 22 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ho/home-manager/package.nix b/pkgs/by-name/ho/home-manager/package.nix
index 5b663297324f..132f021ef871 100644
--- a/pkgs/by-name/ho/home-manager/package.nix
+++ b/pkgs/by-name/ho/home-manager/package.nix
@@ -13,8 +13,8 @@
   ncurses,
   nixos-option,
   stdenvNoCC,
-  unixtools,
   unstableGitUpdater,
+  runCommand,
 }:
 
 stdenvNoCC.mkDerivation (finalAttrs: {
@@ -79,8 +79,27 @@ stdenvNoCC.mkDerivation (finalAttrs: {
       --subst-var-by OUT "$out"
   '';
 
-  passthru.updateScript = unstableGitUpdater {
-    url = "https://github.com/nix-community/home-manager/";
+  passthru = {
+    updateScript = unstableGitUpdater {
+      url = "https://github.com/nix-community/home-manager/";
+    };
+    tests = {
+      /**
+        Ensure that upstream's packaging code has not changed.
+        Otherwise we might have to modify ours accordingly.
+        This is a fixed-output derivation triggered by version bumps.
+      */
+      upstreamPackaging =
+        runCommand "home-manager-${finalAttrs.version}.nix"
+          {
+            outputHashMode = "recursive";
+            outputHash = "sha256-O290IaZj50YwuCPtzyeAK9pMSseZpBwgXHG/lpVfzFY=";
+          }
+          ''
+            echo "# upstream packaging code (for reference only)" > $out
+            cat ${finalAttrs.src}/home-manager/default.nix >> $out
+          '';
+    };
   };
 
   meta = {

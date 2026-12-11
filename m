From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 007/100] cegui: 0-unstable-2025-04-06 -> 0.8.7-unstable-2025-04-06
Date: Fri, 11 Dec 2026 15:51:51 +0000
Message-ID: <600860.patch.3233548febda@nixpkgs.nixlore.dev>
In-Reply-To: <600860@nixpkgs.nixlore.dev>
References: <600860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600860/commits/3233548febdadc34e95fbc671b0b371f02fac5b4
X-GitHub-Login: daniellaing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/ce/cegui/package.nix | 13 ++++++-------
 1 file changed, 6 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ce/cegui/package.nix b/pkgs/by-name/ce/cegui/package.nix
index 86549ac36cb4..fb9230ad78aa 100644
--- a/pkgs/by-name/ce/cegui/package.nix
+++ b/pkgs/by-name/ce/cegui/package.nix
@@ -9,11 +9,12 @@
   expat,
   libiconv,
   unstableGitUpdater,
+  writeShellScript,
 }:
 
 stdenv.mkDerivation {
   pname = "cegui";
-  version = "0-unstable-2025-04-06";
+  version = "0.8.7-unstable-2025-04-06";
 
   src = fetchFromGitHub {
     owner = "paroj";
@@ -51,12 +52,10 @@ stdenv.mkDerivation {
 
   passthru.updateScript = unstableGitUpdater {
     branch = "v0";
-    # The above branch is separate from the branch with the latest tags, so the updater doesn't pick them up
-    # This is what would be used to handle upstream's format, if it was able to see the tags
-    # tagConverter = writeShellScript "cegui-tag-converter.sh" ''
-    #   sed -e 's/^v//g' -e 's/-/./g'
-    # '';
-    hardcodeZeroVersion = true;
+    # v0-8-7 -> 0.8.7
+    tagConverter = writeShellScript "cegui-tag-converter.sh" ''
+      sed -e 's/^v//g' -e 's/-/./g'
+    '';
   };
 
   meta = {

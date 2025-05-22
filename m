From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] freecad: add update script
Date: Thu, 22 May 2025 01:48:49 +0000
Message-ID: <409606.patch.1a36b0201daf@nixpkgs.nixlore.dev>
In-Reply-To: <409606@nixpkgs.nixlore.dev>
References: <409606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409606/commits/1a36b0201daf335f16dd3c45abe23dbbc7fa8c58
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit caabf7b80a9ed6aac08ccef8a037a4554538feff)
---
 pkgs/by-name/fr/freecad/package.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/fr/freecad/package.nix b/pkgs/by-name/fr/freecad/package.nix
index cd3e21f4533d..6f5462cb38d4 100644
--- a/pkgs/by-name/fr/freecad/package.nix
+++ b/pkgs/by-name/fr/freecad/package.nix
@@ -37,6 +37,7 @@
   qtVersion ? 5,
   qt5,
   qt6,
+  nix-update-script,
 }:
 let
   inherit (python311Packages)
@@ -210,7 +211,15 @@ freecad-utils.makeCustomizable (
       ln -s $out/bin/FreeCADCmd $out/bin/freecadcmd
     '';
 
-    passthru.tests = callPackage ./tests { };
+    passthru = {
+      tests = callPackage ./tests { };
+      updateScript = nix-update-script {
+        extraArgs = [
+          "--version-regex"
+          "([0-9.]+)"
+        ];
+      };
+    };
 
     meta = {
       homepage = "https://www.freecad.org";

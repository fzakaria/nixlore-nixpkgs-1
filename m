From: "patka" <patka@patka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] intelephense: 1.12.6 -> 1.14.1
Date: Fri, 28 Feb 2025 19:09:50 +0000
Message-ID: <385873.patch.a719a4fe0417@nixpkgs.nixlore.dev>
In-Reply-To: <385873@nixpkgs.nixlore.dev>
References: <385873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385873/commits/a719a4fe041795e84acd8551df80efe49bdbdeda
X-GitHub-Login: patka-123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

also removed the update script because it will not magically update the lock file
---
 pkgs/by-name/in/intelephense/package-lock.json | 2 +-
 pkgs/by-name/in/intelephense/package.nix       | 9 +++------
 2 files changed, 4 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/in/intelephense/package-lock.json b/pkgs/by-name/in/intelephense/package-lock.json
index 929b32e71750..91ccdb19b2b7 100644
--- a/pkgs/by-name/in/intelephense/package-lock.json
+++ b/pkgs/by-name/in/intelephense/package-lock.json
@@ -5670,4 +5670,4 @@
       }
     }
   }
-}
+}
\ No newline at end of file
diff --git a/pkgs/by-name/in/intelephense/package.nix b/pkgs/by-name/in/intelephense/package.nix
index 21d561e108b0..1425ee0140c1 100644
--- a/pkgs/by-name/in/intelephense/package.nix
+++ b/pkgs/by-name/in/intelephense/package.nix
@@ -2,10 +2,9 @@
   lib,
   buildNpmPackage,
   fetchurl,
-  nix-update-script,
 }:
 let
-  version = "1.12.6";
+  version = "1.14.1";
 in
 buildNpmPackage {
   pname = "intelephense";
@@ -13,19 +12,17 @@ buildNpmPackage {
 
   src = fetchurl {
     url = "https://registry.npmjs.org/intelephense/-/intelephense-${version}.tgz";
-    hash = "sha256-p2x5Ayipoxk77x0v+zRhg86dbRHuBBk1Iegk/FaZrU4=";
+    hash = "sha256-6TT8RYg6l6Vcua0t5Mn+N/t5FehmY9nOxYAgvSFOre8=";
   };
 
   postPatch = ''
     cp ${./package-lock.json} package-lock.json
   '';
 
-  npmDepsHash = "sha256-C60qxPuaiJZ8uQDfDwY+KJUHhXMioPrHnDNJ0bH7N9o=";
+  npmDepsHash = "sha256-FNafLqlyGopWShr0Ltw1YqaY/Ik9TAT8oHO6tQBTiQc=";
 
   dontNpmBuild = true;
 
-  passthru.updateScript = nix-update-script { };
-
   meta = {
     description = "Professional PHP tooling for any Language Server Protocol capable editor";
     homepage = "https://intelephense.com/";

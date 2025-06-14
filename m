From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] nosql-workbench: use undmg-hdiutil
Date: Sat, 14 Jun 2025 11:30:18 +0000
Message-ID: <416666.patch.02fe9c41b272@nixpkgs.nixlore.dev>
In-Reply-To: <416666@nixpkgs.nixlore.dev>
References: <416666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416666/commits/02fe9c41b27218137571a6a6ab6033c3f91565c9
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/nosql-workbench/package.nix | 10 +++-------
 1 file changed, 3 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/no/nosql-workbench/package.nix b/pkgs/by-name/no/nosql-workbench/package.nix
index d3d3d4c4f4b9..6f4f95441ac2 100644
--- a/pkgs/by-name/no/nosql-workbench/package.nix
+++ b/pkgs/by-name/no/nosql-workbench/package.nix
@@ -4,7 +4,7 @@
   fetchurl,
   jdk21,
   stdenv,
-  _7zz,
+  undmg-hdiutil,
 }:
 let
   pname = "nosql-workbench";
@@ -50,12 +50,8 @@ if stdenv.hostPlatform.isDarwin then
       meta
       ;
 
-    sourceRoot = ".";
-
-    # DMG file is using APFS which is unsupported by "undmg".
-    # Instead, use "7zz" to extract the contents.
-    # "undmg" issue: https://github.com/matthewbauer/undmg/issues/4
-    nativeBuildInputs = [ _7zz ];
+    # dmg is APFS formatted
+    nativeBuildInputs = [ undmg-hdiutil ];
 
     buildInputs = [ jdk21 ];
 

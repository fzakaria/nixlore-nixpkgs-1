From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] smb3-foundry: do some small cleanup
Date: Mon, 30 Dec 2024 04:43:12 +0000
Message-ID: <369299.patch.c5a3212640d3@nixpkgs.nixlore.dev>
In-Reply-To: <369299@nixpkgs.nixlore.dev>
References: <369299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369299/commits/c5a3212640d31e6c1b8dbe1e00adba2d52f8080f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sm/smb3-foundry/package.nix | 19 +++++++++----------
 1 file changed, 9 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/sm/smb3-foundry/package.nix b/pkgs/by-name/sm/smb3-foundry/package.nix
index 22555aa6bef3..1116d44f60cd 100644
--- a/pkgs/by-name/sm/smb3-foundry/package.nix
+++ b/pkgs/by-name/sm/smb3-foundry/package.nix
@@ -6,15 +6,14 @@
 }:
 
 let
-  python = (
-    python3.withPackages (
-      ps: with ps; [
-        pyside6
-        py65
-        qdarkstyle
-      ]
-    )
+  python = python3.withPackages (
+    ps: with ps; [
+      pyside6
+      py65
+      qdarkstyle
+    ]
   );
+
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "smb3-foundry";
@@ -23,7 +22,7 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "mchlnix";
     repo = "SMB3-Foundry";
-    rev = "refs/tags/${finalAttrs.version}";
+    tag = finalAttrs.version;
     hash = "sha256-9pztxzgdPqrTNUMtD9boxtqb32LCsGMoa/bBq5GSJ1I=";
   };
 
@@ -42,7 +41,7 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   meta = {
-    changelog = "https://github.com/mchlnix/SMB3-Foundry/releases/tag/${finalAttrs.version}";
+    changelog = "https://github.com/mchlnix/SMB3-Foundry/releases/tag/${finalAttrs.src.tag}";
     description = "Modern Super Mario Bros. 3 Level Editor";
     homepage = "https://github.com/mchlnix/SMB3-Foundry";
     license = lib.licenses.gpl3Only;

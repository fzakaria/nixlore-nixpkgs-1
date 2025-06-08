From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] gtkd: avoid with lib;
Date: Sun, 08 Jun 2025 17:10:01 +0000
Message-ID: <415071.patch.81c9af4c4c58@nixpkgs.nixlore.dev>
In-Reply-To: <415071@nixpkgs.nixlore.dev>
References: <415071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415071/commits/81c9af4c4c58d25821292827cd74b28981db5c58
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gt/gtkd/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gt/gtkd/package.nix b/pkgs/by-name/gt/gtkd/package.nix
index e57ae1cc6afa..2797c08dc915 100644
--- a/pkgs/by-name/gt/gtkd/package.nix
+++ b/pkgs/by-name/gt/gtkd/package.nix
@@ -156,10 +156,10 @@ stdenv.mkDerivation rec {
     inherit dcompiler;
   };
 
-  meta = with lib; {
+  meta = {
     description = "D binding and OO wrapper for GTK";
     homepage = "https://gtkd.org";
-    license = licenses.lgpl3Plus;
-    platforms = platforms.linux ++ platforms.darwin;
+    license = lib.licenses.lgpl3Plus;
+    platforms = with lib.platforms; linux ++ darwin;
   };
 }

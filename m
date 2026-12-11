From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] atop: enable strictDeps and structuredAttrs
Date: Fri, 11 Dec 2026 20:05:37 +0000
Message-ID: <600993.patch.7aecdc8b3536@nixpkgs.nixlore.dev>
In-Reply-To: <600993@nixpkgs.nixlore.dev>
References: <600993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600993/commits/7aecdc8b353658ad0be6ef571967839580f77651
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/at/atop/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/at/atop/package.nix b/pkgs/by-name/at/atop/package.nix
index f5dcfc82c50b..0f1f8d4c732d 100644
--- a/pkgs/by-name/at/atop/package.nix
+++ b/pkgs/by-name/at/atop/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchurl,
+  bashNonInteractive,
   glib,
   zlib,
   ncurses,
@@ -23,6 +24,9 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-6hgvhMn1LKki5a9PF9/5f/QkQApPL5I5Mxemr2bmqHQ=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     pkg-config
   ]
@@ -31,6 +35,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
+    bashNonInteractive # Shebang of atop-pm.sh
     glib
     zlib
     ncurses

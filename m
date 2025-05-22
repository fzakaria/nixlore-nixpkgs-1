From: "Arnout Engelen" <arnout@bzzt.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] notion: 4.0.3 -> 4.0.4
Date: Thu, 22 May 2025 11:26:31 +0000
Message-ID: <409724.patch.13f89696ea54@nixpkgs.nixlore.dev>
In-Reply-To: <409724@nixpkgs.nixlore.dev>
References: <409724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409724/commits/13f89696ea547abb0557e296eaf2951c93b0b76f
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

removes the need for patches
---
 pkgs/by-name/no/notion/package.nix | 14 ++------------
 1 file changed, 2 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/no/notion/package.nix b/pkgs/by-name/no/notion/package.nix
index da7a28082e51..7d52d18312b3 100644
--- a/pkgs/by-name/no/notion/package.nix
+++ b/pkgs/by-name/no/notion/package.nix
@@ -21,25 +21,15 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "notion";
-  version = "4.0.3";
+  version = "4.0.4";
 
   src = fetchFromGitHub {
     owner = "raboof";
     repo = "notion";
     tag = finalAttrs.version;
-    hash = "sha256-Ll4thDS8fHxkm2IuGjePPVPyPPrz7yDzpKVloFuk/yE=";
+    hash = "sha256-L7WL8zn1Qkf5sqrhqZJqFe4B1l9ULXI3pt3Jpc87huk=";
   };
 
-  postPatch = ''
-    # Fix build failure due missing headers
-    sed -i '1i#define _POSIX_C_SOURCE 200809L' mod_notionflux/notionflux/notionflux.c
-    sed -i '2i#include <stdio.h>' mod_notionflux/notionflux/notionflux.c
-    sed -i '3i#include <string.h>' mod_notionflux/notionflux/notionflux.c
-
-    # error: 'PATH_MAX' undeclared
-    sed 1i'#include <linux/limits.h>' -i mod_notionflux/notionflux/notionflux.c
-  '';
-
   nativeBuildInputs = [
     gettext
     groff

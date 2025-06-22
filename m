From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] freerdp: 3.15.0-unstable-2025-05-16 -> 3.16.0
Date: Sun, 22 Jun 2025 14:05:10 +0000
Message-ID: <418999.patch.004ba2b82737@nixpkgs.nixlore.dev>
In-Reply-To: <418999@nixpkgs.nixlore.dev>
References: <418999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418999/commits/004ba2b82737d6755855ff9097656927d0423cc1
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/FreeRDP/FreeRDP/releases/tag/3.16.0
---
 pkgs/by-name/fr/freerdp/package.nix | 14 ++------------
 1 file changed, 2 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/fr/freerdp/package.nix b/pkgs/by-name/fr/freerdp/package.nix
index 340e0e1704eb..f8a72d6f8010 100644
--- a/pkgs/by-name/fr/freerdp/package.nix
+++ b/pkgs/by-name/fr/freerdp/package.nix
@@ -2,7 +2,6 @@
   stdenv,
   lib,
   fetchFromGitHub,
-  fetchpatch2,
   cmake,
   writableTmpDirAsHomeHook,
   docbook-xsl-nons,
@@ -64,24 +63,15 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "freerdp";
-  version = "3.15.0-unstable-2025-05-16";
+  version = "3.16.0";
 
   src = fetchFromGitHub {
     owner = "FreeRDP";
     repo = "FreeRDP";
     rev = finalAttrs.version;
-    hash = "sha256-xz1vP58hElXe/jLVrJOSpXcbqShBV7LHRpzqPLa2fDU=";
+    hash = "sha256-HF4Is3ak2nYD2Fq6HGHwyM5OTBVqYqbB22otOprzfiQ=";
   };
 
-  patches = [
-    # Patch from https://github.com/FreeRDP/FreeRDP/pull/11439
-    # To be removed at the next release
-    (fetchpatch2 {
-      url = "https://github.com/FreeRDP/FreeRDP/commit/67fabc34dce7aa3543e152f78cb4ea88ac9d1244.patch";
-      hash = "sha256-kYCEjH1kXZJbg2sN6YNhh+y19HTTCaC7neof8DTKZ/8=";
-    })
-  ];
-
   postPatch =
     ''
       # skip NIB file generation on darwin

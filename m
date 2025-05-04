From: "misuzu" <bakalolka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libcdio: revert "use fetchFromGitHub", fixes cross
Date: Sun, 04 May 2025 07:39:11 +0000
Message-ID: <404064.patch.f4b017298fab@nixpkgs.nixlore.dev>
In-Reply-To: <404064@nixpkgs.nixlore.dev>
References: <404064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404064/commits/f4b017298fab192ab4c0e73904c01291165b4b51
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 937c706c27a925ca60c93896f36a10b488b84dcd.
---
 pkgs/by-name/li/libcdio/package.nix | 24 ++++--------------------
 1 file changed, 4 insertions(+), 20 deletions(-)

diff --git a/pkgs/by-name/li/libcdio/package.nix b/pkgs/by-name/li/libcdio/package.nix
index 73f1f6de7667..b92ebec28b7e 100644
--- a/pkgs/by-name/li/libcdio/package.nix
+++ b/pkgs/by-name/li/libcdio/package.nix
@@ -1,11 +1,9 @@
 {
   lib,
   stdenv,
-  fetchFromGitHub,
   nix-update-script,
-  autoreconfHook,
   testers,
-  texinfo,
+  fetchurl,
   libcddb,
   pkg-config,
   ncurses,
@@ -17,11 +15,9 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "libcdio";
   version = "2.2.0";
 
-  src = fetchFromGitHub {
-    owner = "libcdio";
-    repo = "libcdio";
-    tag = finalAttrs.version;
-    hash = "sha256-izjZk2kz9PkLm9+INUdl1e7jMz3nUsQKdplKI9Io+CM=";
+  src = fetchurl {
+    url = "https://github.com/libcdio/libcdio/releases/download/${finalAttrs.version}/${finalAttrs.pname}-${finalAttrs.version}.tar.bz2";
+    hash = "sha256-b4+99NGJz2Pyp6FUnFFs1yDHsiLHqq28kkom50WkhTk=";
   };
 
   env = lib.optionalAttrs stdenv.is32bit {
@@ -30,23 +26,11 @@ stdenv.mkDerivation (finalAttrs: {
 
   postPatch = ''
     patchShebangs .
-    echo "
-    @set UPDATED 1 January 1970
-    @set UPDATED-MONTH January 1970
-    @set EDITION ${finalAttrs.version}
-    @set VERSION ${finalAttrs.version}
-    " > doc/version.texi
   '';
 
-  configureFlags = [
-    (lib.enableFeature true "maintainer-mode")
-  ];
-
   nativeBuildInputs = [
     pkg-config
     help2man
-    autoreconfHook
-    texinfo
   ];
 
   buildInputs = [

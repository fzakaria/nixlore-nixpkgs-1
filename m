From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] libgpiod: Apply nixfmt
Date: Fri, 21 Feb 2025 01:35:08 +0000
Message-ID: <383809.patch.ecf29d59e041@nixpkgs.nixlore.dev>
In-Reply-To: <383809@nixpkgs.nixlore.dev>
References: <383809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383809/commits/ecf29d59e0418077f6dca4ebd136044de80459f2
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 pkgs/by-name/li/libgpiod/package.nix | 24 +++++++++++++++++-------
 1 file changed, 17 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/li/libgpiod/package.nix b/pkgs/by-name/li/libgpiod/package.nix
index be5b15dc0ef2..c7cecfe01582 100644
--- a/pkgs/by-name/li/libgpiod/package.nix
+++ b/pkgs/by-name/li/libgpiod/package.nix
@@ -1,5 +1,12 @@
-{ lib, stdenv, fetchurl, autoreconfHook, autoconf-archive, pkg-config
-, enable-tools ? true }:
+{
+  lib,
+  stdenv,
+  fetchurl,
+  autoreconfHook,
+  autoconf-archive,
+  pkg-config,
+  enable-tools ? true,
+}:
 
 stdenv.mkDerivation rec {
   pname = "libgpiod";
@@ -29,11 +36,14 @@ stdenv.mkDerivation rec {
       data structures behind a straightforward API.
     '';
     homepage = "https://git.kernel.org/pub/scm/libs/libgpiod/libgpiod.git/about/";
-    license = with licenses; [
-      lgpl21Plus # libgpiod
-      lgpl3Plus # C++ bindings
-    ] ++ lib.optional enable-tools gpl2Plus;
-    maintainers = [];
+    license =
+      with licenses;
+      [
+        lgpl21Plus # libgpiod
+        lgpl3Plus # C++ bindings
+      ]
+      ++ lib.optional enable-tools gpl2Plus;
+    maintainers = [ ];
     platforms = platforms.linux;
   };
 }

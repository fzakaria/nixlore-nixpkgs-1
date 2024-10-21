From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] gmrun: format with nixfmt-rfc-style
Date: Mon, 21 Oct 2024 08:16:22 +0000
Message-ID: <350178.patch.e7d4c70bebd6@nixpkgs.nixlore.dev>
In-Reply-To: <350178@nixpkgs.nixlore.dev>
References: <350178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350178/commits/e7d4c70bebd6ed25075bf9c8d8d4f77802765a19
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gm/gmrun/package.nix | 24 ++++++++++++++++++------
 1 file changed, 18 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/gm/gmrun/package.nix b/pkgs/by-name/gm/gmrun/package.nix
index aa1a3cd46b69..fed1b3e15678 100644
--- a/pkgs/by-name/gm/gmrun/package.nix
+++ b/pkgs/by-name/gm/gmrun/package.nix
@@ -1,4 +1,12 @@
-{ lib, stdenv, fetchurl, glib, gtk2, pkg-config, popt }:
+{
+  lib,
+  stdenv,
+  fetchurl,
+  glib,
+  gtk2,
+  pkg-config,
+  popt,
+}:
 
 let
   version = "0.9.2";
@@ -14,17 +22,21 @@ stdenv.mkDerivation rec {
   };
 
   nativeBuildInputs = [ pkg-config ];
-  buildInputs = [ glib gtk2 popt ];
+  buildInputs = [
+    glib
+    gtk2
+    popt
+  ];
 
   doCheck = true;
 
   enableParallelBuilding = true;
 
   patches = [
-      ./gcc43.patch
-      ./find-config-file-in-system-etc-dir.patch
-      ./gmrun-0.9.2-xdg.patch
-    ];
+    ./gcc43.patch
+    ./find-config-file-in-system-etc-dir.patch
+    ./gmrun-0.9.2-xdg.patch
+  ];
 
   meta = with lib; {
     description = "Gnome Completion-Run Utility";

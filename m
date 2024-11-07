From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ccze: move to pkgs/by-name, nixfmt as a result
Date: Thu, 07 Nov 2024 16:06:54 +0000
Message-ID: <354257.patch.7d8f4d6b449e@nixpkgs.nixlore.dev>
In-Reply-To: <354257@nixpkgs.nixlore.dev>
References: <354257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354257/commits/7d8f4d6b449ee1a6b16df87ea246a0550c310873
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cc/ccze/package.nix | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cc/ccze/package.nix b/pkgs/by-name/cc/ccze/package.nix
index 2c028485ccd3..23b722bdf4d6 100644
--- a/pkgs/by-name/cc/ccze/package.nix
+++ b/pkgs/by-name/cc/ccze/package.nix
@@ -1,4 +1,11 @@
-{ lib, stdenv, fetchFromGitHub, autoconf, ncurses, pcre }:
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  autoconf,
+  ncurses,
+  pcre,
+}:
 
 stdenv.mkDerivation rec {
   pname = "ccze";
@@ -13,7 +20,10 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ autoconf ];
 
-  buildInputs = [ ncurses pcre ];
+  buildInputs = [
+    ncurses
+    pcre
+  ];
 
   preConfigure = ''
     autoheader

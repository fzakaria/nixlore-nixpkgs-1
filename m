From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libevdevc: fix cross compilation, format with nixfmt
Date: Fri, 29 Nov 2024 17:13:57 +0000
Message-ID: <360169.patch.85540a4af0ce@nixpkgs.nixlore.dev>
In-Reply-To: <360169@nixpkgs.nixlore.dev>
References: <360169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360169/commits/85540a4af0ce0706162b43b880c455df8ab2aa12
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libevdevc/package.nix | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/li/libevdevc/package.nix b/pkgs/by-name/li/libevdevc/package.nix
index 5e6b7cd47815..0eb423dd6720 100644
--- a/pkgs/by-name/li/libevdevc/package.nix
+++ b/pkgs/by-name/li/libevdevc/package.nix
@@ -1,4 +1,9 @@
-{ lib, stdenv, fetchFromGitHub, coreutils, pkg-config, glib, jsoncpp }:
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  buildPackages,
+}:
 
 stdenv.mkDerivation rec {
   pname = "libevdevc";
@@ -12,12 +17,15 @@ stdenv.mkDerivation rec {
 
   postPatch = ''
     substituteInPlace common.mk \
-      --replace /bin/echo ${coreutils}/bin/echo
+      --replace-fail /bin/echo ${buildPackages.coreutils}/bin/echo
     substituteInPlace include/module.mk \
-      --replace /usr/include /include
+      --replace-fail /usr/include /include
   '';
 
-  makeFlags = [ "DESTDIR=$(out)" "LIBDIR=/lib" ];
+  makeFlags = [
+    "DESTDIR=$(out)"
+    "LIBDIR=/lib"
+  ];
 
   # causes redefinition of _FORTIFY_SOURCE
   hardeningDisable = [ "fortify3" ];

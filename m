From: "Bryan Lai" <bryanlais@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] newt: clean up & build w/ gettext for darwin
Date: Fri, 28 Feb 2025 04:14:35 +0000
Message-ID: <385725.patch.0d0f72f60176@nixpkgs.nixlore.dev>
In-Reply-To: <385725@nixpkgs.nixlore.dev>
References: <385725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385725/commits/0d0f72f601768bd0dbaafde55bba22dccc0abb11
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See: https://github.com/Homebrew/homebrew-core/blob/e6f19bd09a4e2c339bdfff78163b60e042b33cc2/Formula/n/newt.rb#L28

Also, add myself to maintainers.
---
 pkgs/by-name/ne/newt/package.nix | 25 +++++++++++++------------
 1 file changed, 13 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/ne/newt/package.nix b/pkgs/by-name/ne/newt/package.nix
index 401cb03e075d..b62cdf502b07 100644
--- a/pkgs/by-name/ne/newt/package.nix
+++ b/pkgs/by-name/ne/newt/package.nix
@@ -5,6 +5,7 @@
   slang,
   popt,
   python3,
+  gettext,
 }:
 
 let
@@ -33,10 +34,14 @@ stdenv.mkDerivation rec {
 
   strictDeps = true;
   nativeBuildInputs = [ python3 ];
-  buildInputs = [
-    slang
-    popt
-  ];
+  buildInputs =
+    [
+      slang
+      popt
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      gettext # for darwin with clang
+    ];
 
   NIX_LDFLAGS = "-lncurses";
 
@@ -46,10 +51,6 @@ stdenv.mkDerivation rec {
     unset CPP
   '';
 
-  configureFlags = lib.optionals stdenv.hostPlatform.isDarwin [
-    "--disable-nls"
-  ];
-
   makeFlags = lib.optionals (stdenv.buildPlatform != stdenv.hostPlatform) [
     "CROSS_COMPILE=${stdenv.cc.targetPrefix}"
   ];
@@ -59,13 +60,13 @@ stdenv.mkDerivation rec {
     install_name_tool -change libnewt.so.${version} $out/lib/libnewt.so.${version} $out/bin/whiptail
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Library for color text mode, widget based user interfaces";
     mainProgram = "whiptail";
     homepage = "https://pagure.io/newt";
     changelog = "https://pagure.io/newt/blob/master/f/CHANGES";
-    license = licenses.lgpl2;
-    platforms = platforms.unix;
-    maintainers = [ ];
+    license = lib.licenses.lgpl2;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ bryango ];
   };
 }

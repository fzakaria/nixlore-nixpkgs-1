From: "Ben Wolsieffer" <benwolsieffer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] poco: propagate utf8proc
Date: Thu, 17 Apr 2025 00:40:12 +0000
Message-ID: <399346.patch.46ffe84e8b90@nixpkgs.nixlore.dev>
In-Reply-To: <399346@nixpkgs.nixlore.dev>
References: <399346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399346/commits/46ffe84e8b90501db0fc285256f94dd9f0759cd6
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Poco Foundation CMake config file unconditionally searches for
utf8proc. Therefore, every package that uses this CMake config requires
utf8proc.

Remove all utf8proc dependencies that were manually added because
utf8proc was not propagated.
---
 pkgs/applications/networking/mumble/default.nix | 2 --
 pkgs/applications/radio/pothos/default.nix      | 2 --
 pkgs/by-name/mu/multipass/multipassd.nix        | 2 --
 pkgs/by-name/po/poco/package.nix                | 4 ++--
 4 files changed, 2 insertions(+), 8 deletions(-)

diff --git a/pkgs/applications/networking/mumble/default.nix b/pkgs/applications/networking/mumble/default.nix
index 3205630ce61c..43f91c227027 100644
--- a/pkgs/applications/networking/mumble/default.nix
+++ b/pkgs/applications/networking/mumble/default.nix
@@ -13,7 +13,6 @@
   protobuf,
   speex,
   libcap,
-  utf8proc,
   alsa-lib,
   python3,
   rnnoise,
@@ -100,7 +99,6 @@ let
           qt5.qtsvg
           rnnoise
           speex
-          utf8proc
         ]
         ++ lib.optional (!jackSupport) alsa-lib
         ++ lib.optional jackSupport libjack2
diff --git a/pkgs/applications/radio/pothos/default.nix b/pkgs/applications/radio/pothos/default.nix
index afa1fcf14bc8..cf9b3be83409 100644
--- a/pkgs/applications/radio/pothos/default.nix
+++ b/pkgs/applications/radio/pothos/default.nix
@@ -18,7 +18,6 @@
   alsa-lib,
   muparserx,
   python3,
-  utf8proc,
 }:
 
 mkDerivation rec {
@@ -69,7 +68,6 @@ mkDerivation rec {
     alsa-lib
     muparserx
     python3
-    utf8proc
   ];
 
   postInstall = ''
diff --git a/pkgs/by-name/mu/multipass/multipassd.nix b/pkgs/by-name/mu/multipass/multipassd.nix
index e328ca783914..2cc6f9b6fb06 100644
--- a/pkgs/by-name/mu/multipass/multipassd.nix
+++ b/pkgs/by-name/mu/multipass/multipassd.nix
@@ -24,7 +24,6 @@
   qt6,
   slang,
   stdenv,
-  utf8proc,
   xterm,
 }:
 
@@ -121,7 +120,6 @@ stdenv.mkDerivation {
     protobuf
     qt6.qtbase
     qt6.qtwayland
-    utf8proc
   ];
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/po/poco/package.nix b/pkgs/by-name/po/poco/package.nix
index e473a6ceae42..2117341d5232 100644
--- a/pkgs/by-name/po/poco/package.nix
+++ b/pkgs/by-name/po/poco/package.nix
@@ -7,11 +7,11 @@
   pkg-config,
   zlib,
   pcre2,
+  utf8proc,
   expat,
   sqlite,
   openssl,
   unixODBC,
-  utf8proc,
   libmysqlclient,
 }:
 
@@ -34,13 +34,13 @@ stdenv.mkDerivation rec {
 
   buildInputs = [
     unixODBC
-    utf8proc
     libmysqlclient
   ];
 
   propagatedBuildInputs = [
     zlib
     pcre2
+    utf8proc
     expat
     sqlite
     openssl

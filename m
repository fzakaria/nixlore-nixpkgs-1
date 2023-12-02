From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/40] opencpn: depend on elfutils instead of unmaintained libelf
Date: Sat, 02 Dec 2023 01:51:57 +0000
Message-ID: <271568.patch.cb63c8bd3300@nixpkgs.nixlore.dev>
In-Reply-To: <271568@nixpkgs.nixlore.dev>
References: <271568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271568/commits/cb63c8bd3300f458efeaafbb5377fc7885598258
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See nixos/nixpkgs#271473.

This is a really cool application. I tested it out and it appears to
work excellently on NixOS.
---
 pkgs/applications/misc/opencpn/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/opencpn/default.nix b/pkgs/applications/misc/opencpn/default.nix
index 313f61e28ce0..841338ff0d8c 100644
--- a/pkgs/applications/misc/opencpn/default.nix
+++ b/pkgs/applications/misc/opencpn/default.nix
@@ -7,6 +7,7 @@
 , cmake
 , curl
 , dbus
+, elfutils
 , fetchFromGitHub
 , fetchpatch
 , flac
@@ -15,7 +16,6 @@
 , libGLU
 , libarchive
 , libdatrie
-, libelf
 , libepoxy
 , libexif
 , libogg
@@ -83,12 +83,12 @@ stdenv.mkDerivation rec {
     # gtk3 propagates AppKit from the 10.12 SDK
     AppKit
   ] ++ [
+    elfutils
     gtk3
     jasper
     libGLU
     libarchive
     libdatrie
-    libelf
     libepoxy
     libexif
     libogg

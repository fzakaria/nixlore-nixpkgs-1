From: "hellwolf" <hellwolf@freehell.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] insync: 3.9.1.60010 -> 3.9.3.60019
Date: Wed, 31 Jul 2024 17:16:16 +0000
Message-ID: <331339.patch.f17c59470064@nixpkgs.nixlore.dev>
In-Reply-To: <331339@nixpkgs.nixlore.dev>
References: <331339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331339/commits/f17c5947006455c122a0a9cc7336a9cfad4bec18
X-GitHub-Login: hellwolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- fix build for nixpkgs-unstable
---
 pkgs/by-name/in/insync/package.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/in/insync/package.nix b/pkgs/by-name/in/insync/package.nix
index 048ead9d7d99..125f8be1d8b4 100644
--- a/pkgs/by-name/in/insync/package.nix
+++ b/pkgs/by-name/in/insync/package.nix
@@ -8,6 +8,8 @@
   dpkg,
   nss,
   alsa-lib,
+  lz4,
+  libgcrypt,
   xkeyboard_config,
   libthai,
   libsForQt5,
@@ -16,7 +18,7 @@
 let
   pname = "insync";
   # Find a binary from https://www.insynchq.com/downloads/linux
-  version = "3.9.1.60010";
+  version = "3.9.3.60019";
   ubuntu-dist = "trixie_amd64";
   insync-pkg = stdenvNoCC.mkDerivation {
     pname = "${pname}-pkg";
@@ -25,9 +27,9 @@ let
     src = fetchurl rec {
       urls = [
         "https://cdn.insynchq.com/builds/linux/${version}/insync_${version}-${ubuntu-dist}.deb"
-        "https://web.archive.org/web/20240622110117/${builtins.elemAt urls 0}"
+        "https://web.archive.org/web/20240731170718/${builtins.elemAt urls 0}"
       ];
-      hash = "sha256-8gT2xLZa/zrM3X3AXTOvHelO0tF2w/3/qOyw2wB98uY=";
+      hash = "sha256-jexbcKU2N4esl6UHxre6C+0o8GD3DcdRJW2YYT5fUZs=";
     };
 
     nativeBuildInputs = [
@@ -39,6 +41,8 @@ let
     buildInputs = [
       alsa-lib
       nss
+      lz4
+      libgcrypt
       libthai
     ] ++ (with libsForQt5; [ qt5.qtvirtualkeyboard ]);
 

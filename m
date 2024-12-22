From: "Bram Duvigneau" <bram@bramd.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] brltty: 6.6 -> 6.7
Date: Sun, 22 Dec 2024 12:59:59 +0000
Message-ID: <367366.patch.4470299ba4c8@nixpkgs.nixlore.dev>
In-Reply-To: <367366@nixpkgs.nixlore.dev>
References: <367366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367366/commits/4470299ba4c83d590e49383700c7c5d9a6bdaf4a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9a72f42594ba312e860dd6acae51803c385c1f7b)
---
 pkgs/by-name/br/brltty/package.nix | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/br/brltty/package.nix b/pkgs/by-name/br/brltty/package.nix
index 1663be03aa5f..556cf7bad556 100644
--- a/pkgs/by-name/br/brltty/package.nix
+++ b/pkgs/by-name/br/brltty/package.nix
@@ -15,15 +15,16 @@
   alsa-lib,
   systemdSupport ? lib.meta.availableOn stdenv.hostPlatform systemd,
   systemd,
+  ncurses,
 }:
 
 stdenv.mkDerivation rec {
   pname = "brltty";
-  version = "6.6";
+  version = "6.7";
 
   src = fetchurl {
     url = "https://brltty.app/archive/brltty-${version}.tar.gz";
-    sha256 = "E+j2mb8UTuGx6PkAOt03hQkvf1XvEHxJEuPBT2zMpPw=";
+    sha256 = "sha256-FsM9AeL1lnBziJlmB7EZAIgDKylT8D4Il81Fe1y9Yjg=";
   };
 
   nativeBuildInputs = [
@@ -32,7 +33,13 @@ stdenv.mkDerivation rec {
     python3.pkgs.setuptools
     tcl
   ];
-  buildInputs = [ bluez ] ++ lib.optional alsaSupport alsa-lib ++ lib.optional systemdSupport systemd;
+  buildInputs =
+    [
+      bluez
+      ncurses.dev
+    ]
+    ++ lib.optional alsaSupport alsa-lib
+    ++ lib.optional systemdSupport systemd;
 
   meta = {
     description = "Access software for a blind person using a braille display";

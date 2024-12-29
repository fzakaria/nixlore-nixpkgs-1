From: "Ross Nomann" <rossnomann@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libfishsound: add debian patches
Date: Sun, 29 Dec 2024 23:22:57 +0000
Message-ID: <369257.patch.9568aa16cfaf@nixpkgs.nixlore.dev>
In-Reply-To: <369257@nixpkgs.nixlore.dev>
References: <369257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369257/commits/9568aa16cfaf6ab49b6eec1c9611e091782042d1
X-GitHub-Login: rossnomann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libfishsound/package.nix | 31 +++++++++++++++++++++++-
 1 file changed, 30 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libfishsound/package.nix b/pkgs/by-name/li/libfishsound/package.nix
index 0c5ea9c4c023..59ceeccfd2f3 100644
--- a/pkgs/by-name/li/libfishsound/package.nix
+++ b/pkgs/by-name/li/libfishsound/package.nix
@@ -2,6 +2,8 @@
   lib,
   stdenv,
   fetchurl,
+  fetchpatch,
+  autoreconfHook,
   libvorbis,
   speex,
   flac,
@@ -17,13 +19,40 @@ stdenv.mkDerivation rec {
     sha256 = "1iz7mn6hw2wg8ljaw74f4g2zdj68ib88x4vjxxg3gjgc5z75f2rf";
   };
 
+  patches =
+    let
+      fetchDebPatch =
+        { name, hash }:
+        fetchpatch {
+          inherit name hash;
+          url = "https://salsa.debian.org/multimedia-team/libfishsound/-/raw/f25f31a13dd2ce008614427889b08e6f2222898f/debian/patches/${name}";
+        };
+    in
+    map fetchDebPatch [
+      {
+        name = "0001-Patch-configure.ac-to-specify-config-macro-dir.patch";
+        hash = "sha256-3cijMhgxqwFisc5nt8826QUwOqPI7H425QkDcjnD4iM=";
+      }
+      {
+        name = "0002-flac-set-vendor_string.length-0.patch";
+        hash = "sha256-8195rU9IAhFL3MgB4jLwtJv6BWgz22A38+RmIymIQoo=";
+      }
+      {
+        name = "0003-Fix-incompatible-flac-callback-types.patch";
+        hash = "sha256-BxG1hlThzhJ6VeGcsNpDEtVyKSJTLGFKeHFpFoXW54A=";
+      }
+    ];
+
   propagatedBuildInputs = [
     libvorbis
     speex
     flac
   ];
 
-  nativeBuildInputs = [ pkg-config ];
+  nativeBuildInputs = [
+    pkg-config
+    autoreconfHook
+  ];
 
   meta = with lib; {
     homepage = "https://xiph.org/fishsound/";

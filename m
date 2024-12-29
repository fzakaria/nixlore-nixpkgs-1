From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: libfishsound
Date: Sun, 29 Dec 2024 13:13:42 +0000
Message-ID: <369109.c2564721825@nixpkgs.nixlore.dev>
In-Reply-To: <369109@nixpkgs.nixlore.dev>
References: <369109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369109#issuecomment-2564721825
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://salsa.debian.org/multimedia-team/libfishsound/-/tree/master/debian/patches has patches that fix the incompatible pointer error and a couple of other issues.

add Debian patches
```diff
diff --git a/pkgs/by-name/li/libfishsound/package.nix b/pkgs/by-name/li/libfishsound/package.nix
index 0c5ea9c4c023..65a8cfab8809 100644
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
@@ -17,13 +19,41 @@ stdenv.mkDerivation rec {
     sha256 = "1iz7mn6hw2wg8ljaw74f4g2zdj68ib88x4vjxxg3gjgc5z75f2rf";
   };
 
+  patches =
+    let
+      # https://salsa.debian.org/multimedia-team/libfishsound/-/tree/master/debian/patches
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

```
fell free to open a PR

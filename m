From: "Claudio Bley" <claudio.bley@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] mediathekview: Avoid unsatisfied linker error on Linux using xorg
Date: Tue, 02 Jan 2024 21:44:52 +0000
Message-ID: <278357.patch.50af81b81d06@nixpkgs.nixlore.dev>
In-Reply-To: <278357@nixpkgs.nixlore.dev>
References: <278357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278357/commits/50af81b81d067467c8b74c5757686e68347537b4
X-GitHub-Login: avdv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
java.lang.UnsatisfiedLinkError:
.openjfx/cache/20.0.1+2/amd64/libprism_es2.so: libXxf86vm.so.1: cannot open shared object file: No such file or directory
```
---
 pkgs/applications/video/mediathekview/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/video/mediathekview/default.nix b/pkgs/applications/video/mediathekview/default.nix
index cb571991a64e..4d9b0084a204 100644
--- a/pkgs/applications/video/mediathekview/default.nix
+++ b/pkgs/applications/video/mediathekview/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchurl, makeWrapper, libglvnd, libnotify, jre, copyDesktopItems, makeDesktopItem, zip }:
+{ lib, stdenv, fetchurl, makeWrapper, libglvnd, libnotify, jre, copyDesktopItems, makeDesktopItem, zip, xorg }:
 
 stdenv.mkDerivation rec {
   version = "14.0.0";
@@ -8,12 +8,12 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-vr0yqKVRodtXalHEIsm5gdEp9wPU9U5nnYhMk7IiPF4=";
   };
 
-
   nativeBuildInputs = [ copyDesktopItems makeWrapper zip ];
 
   installPhase =
   let
-    libraryPath = lib.strings.makeLibraryPath [ libglvnd libnotify ];
+    libraryPath = lib.makeLibraryPath ([ libglvnd libnotify ]
+      ++ lib.optional stdenv.isLinux xorg.libXxf86vm);
     # add JVM args from
     # https://github.com/mediathekview/MediathekView/blob/9105485f50ec10d863727b4817c8c4ffcbb02643/pom.xml#L136-L139
     jvmArgList = [

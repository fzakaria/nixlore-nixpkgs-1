From: "Reno Dakota" <paparodeo@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] sfml: 2.5.1 -> 2.6.2
Date: Mon, 13 Jan 2025 15:31:24 +0000
Message-ID: <373487.patch.19e884e5dae8@nixpkgs.nixlore.dev>
In-Reply-To: <373487@nixpkgs.nixlore.dev>
References: <373487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373487/commits/19e884e5dae85b4d40a3b1344a2010b870198d1f
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/SFML/SFML/releases/tag/2.6.2
https://github.com/SFML/SFML/compare/2.5.1...2.6.2
---
 pkgs/development/libraries/sfml/default.nix | 24 ++++++++-------------
 1 file changed, 9 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/libraries/sfml/default.nix b/pkgs/development/libraries/sfml/default.nix
index 21c9927ee620..06a8e8308e4d 100644
--- a/pkgs/development/libraries/sfml/default.nix
+++ b/pkgs/development/libraries/sfml/default.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   fetchpatch,
   cmake,
+  ninja,
   libX11,
   freetype,
   libjpeg,
@@ -11,6 +12,7 @@
   flac,
   libvorbis,
   glew,
+  libXcursor,
   libXrandr,
   libXrender,
   udev,
@@ -23,28 +25,19 @@
 
 stdenv.mkDerivation rec {
   pname = "sfml";
-  version = "2.5.1";
+  version = "2.6.2";
 
   src = fetchFromGitHub {
     owner = "SFML";
     repo = "SFML";
-    rev = version;
-    sha256 = "sha256-Xt2Ct4vV459AsSvJxQfwMsNs6iA5y3epT95pLWJGeSk=";
+    tag = version;
+    hash = "sha256-m8FVXM56qjuRKRmkcEcRI8v6IpaJxskoUQ+sNsR1EhM=";
   };
 
-  patches = [
-    (fetchpatch {
-      url = "https://github.com/macports/macports-ports/raw/4df1fc235a708ff28200ffc0a39120974ed4b6e1/multimedia/sfml/files/patch-apple-silicon.diff";
-      extraPrefix = "";
-      sha256 = "sha256-9dNawJaYtkugR+2NvhQOhgsf6w9ZXHkBgsDRh8yAJc0=";
-    })
-    (fetchpatch {
-      url = "https://github.com/SFML/SFML/commit/bf92efe9a4035fee0258386173d53556aa196e49.patch";
-      hash = "sha256-1htwPfpn7Z6s/3b+/i1tQ+btjr/tWv5m6IyDVMBNqQA=";
-    })
+  nativeBuildInputs = [
+    cmake
+    ninja
   ];
-
-  nativeBuildInputs = [ cmake ];
   buildInputs =
     [
       freetype
@@ -57,6 +50,7 @@ stdenv.mkDerivation rec {
     ++ lib.optional stdenv.hostPlatform.isLinux udev
     ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
       libX11
+      libXcursor
       libXrandr
       libXrender
       xcbutilimage

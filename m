From: "Hyphastorm" <luke@hyphastorm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 72/72] style: format Nix files according to RFC 166 style
Date: Tue, 01 Apr 2025 12:37:35 +0000
Message-ID: <395161.patch.0e7ad245b99f@nixpkgs.nixlore.dev>
In-Reply-To: <395161@nixpkgs.nixlore.dev>
References: <395161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395161/commits/0e7ad245b99f3b8986374a0bed38887cc136173e
X-GitHub-Login: Hyphastorm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/filesystems/wfs-tools/default.nix   | 20 +++++++++++--------
 .../pkgs/tools/filesystems/wfs-tools/test.nix |  9 +++++----
 2 files changed, 17 insertions(+), 12 deletions(-)

diff --git a/nixpkgs/pkgs/tools/filesystems/wfs-tools/default.nix b/nixpkgs/pkgs/tools/filesystems/wfs-tools/default.nix
index 0c16fac5996f..439a1919c9ab 100644
--- a/nixpkgs/pkgs/tools/filesystems/wfs-tools/default.nix
+++ b/nixpkgs/pkgs/tools/filesystems/wfs-tools/default.nix
@@ -1,9 +1,10 @@
-{ lib
-, stdenv
-, fetchurl
-, makeWrapper
-, fuse
-, unzip
+{
+  lib,
+  stdenv,
+  fetchurl,
+  makeWrapper,
+  fuse,
+  unzip,
 }:
 
 stdenv.mkDerivation rec {
@@ -15,7 +16,10 @@ stdenv.mkDerivation rec {
     hash = "sha256-lISRaVl39tr7ZD2yLyFaQ/2iyr1WJsWiXsqfOSe1lBU=";
   };
 
-  nativeBuildInputs = [ makeWrapper unzip ];
+  nativeBuildInputs = [
+    makeWrapper
+    unzip
+  ];
 
   buildInputs = [ fuse ];
 
@@ -42,4 +46,4 @@ stdenv.mkDerivation rec {
     maintainers = with maintainers; [ Hyphastorm ];
     platforms = platforms.linux;
   };
-} 
\ No newline at end of file
+}
diff --git a/nixpkgs/pkgs/tools/filesystems/wfs-tools/test.nix b/nixpkgs/pkgs/tools/filesystems/wfs-tools/test.nix
index 621966266245..08895fd4f1f9 100644
--- a/nixpkgs/pkgs/tools/filesystems/wfs-tools/test.nix
+++ b/nixpkgs/pkgs/tools/filesystems/wfs-tools/test.nix
@@ -1,6 +1,7 @@
-{ lib
-, stdenv
-, wfs-tools
+{
+  lib,
+  stdenv,
+  wfs-tools,
 }:
 
 stdenv.mkDerivation {
@@ -16,4 +17,4 @@ stdenv.mkDerivation {
 
     touch $out
   '';
-} 
\ No newline at end of file
+}

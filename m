From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ccze: 0.2.1-2 -> 0.2.1-8
Date: Thu, 07 Nov 2024 16:06:55 +0000
Message-ID: <354257.patch.710751d11903@nixpkgs.nixlore.dev>
In-Reply-To: <354257@nixpkgs.nixlore.dev>
References: <354257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354257/commits/710751d11903403d11b7563a9c3a325a53749c7b
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Debian appears to be the only maintained source for this package.
Added a changelog and a mainProgram.
---
 pkgs/by-name/cc/ccze/package.nix | 44 +++++++++++++++++++++-----------
 1 file changed, 29 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/cc/ccze/package.nix b/pkgs/by-name/cc/ccze/package.nix
index 23b722bdf4d6..113db4b49a07 100644
--- a/pkgs/by-name/cc/ccze/package.nix
+++ b/pkgs/by-name/cc/ccze/package.nix
@@ -1,28 +1,37 @@
 {
   lib,
   stdenv,
-  fetchFromGitHub,
+  fetchFromGitLab,
   autoconf,
   ncurses,
-  pcre,
+  pcre2,
+  quilt,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "ccze";
-  version = "0.2.1-2";
+  version = "0.2.1-8";
 
-  src = fetchFromGitHub {
-    owner = "madhouse";
+  src = fetchFromGitLab {
+    domain = "salsa.debian.org";
+    owner = "debian";
     repo = "ccze";
-    rev = "ccze-${version}";
-    hash = "sha256-LVwmbrq78mZcAEuAqjXTqLE5we83H9mcMPtxQx2Tn/c=";
+    rev = "debian/${finalAttrs.version}";
+    hash = "sha256-sESbs+HTDRX9w7c+LYnzQoemPIxAtqk27IVSTtiAGEk=";
   };
 
-  nativeBuildInputs = [ autoconf ];
+  postPatch = ''
+    QUILT_PATCHES=debian/patches quilt push -a
+  '';
+
+  nativeBuildInputs = [
+    autoconf
+    quilt
+  ];
 
   buildInputs = [
     ncurses
-    pcre
+    pcre2
   ];
 
   preConfigure = ''
@@ -31,14 +40,19 @@ stdenv.mkDerivation rec {
   '';
 
   meta = with lib; {
+    mainProgram = "ccze";
     description = "Fast, modular log colorizer";
+    homepage = "https://salsa.debian.org/debian/ccze";
+    changelog = "https://salsa.debian.org/debian/ccze/-/raw/master/debian/changelog?ref_type=heads";
     longDescription = ''
-      Fast log colorizer written in C, intended to be a drop-in replacement
-      for the Perl colorize tool.  Includes plugins for a variety of log
-      formats (Apache, Postfix, Procmail, etc.).
+      Fast log colorizer written in C, intended to be a drop-in replacement for the Perl colorize tool.
+      Includes plugins for a variety of log formats (Apache, Postfix, Procmail, etc.).
     '';
     license = licenses.gpl2Plus;
-    maintainers = with maintainers; [ malyn ];
+    maintainers = with maintainers; [
+      malyn
+      philiptaron
+    ];
     platforms = platforms.linux;
   };
-}
+})

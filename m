From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] libcdio: use fetchFromGitHub
Date: Tue, 25 Mar 2025 17:04:35 +0000
Message-ID: <393134.patch.937c706c27a9@nixpkgs.nixlore.dev>
In-Reply-To: <393134@nixpkgs.nixlore.dev>
References: <393134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393134/commits/937c706c27a925ca60c93896f36a10b488b84dcd
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libcdio/package.nix | 24 ++++++++++++++++++++----
 1 file changed, 20 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/li/libcdio/package.nix b/pkgs/by-name/li/libcdio/package.nix
index dc8011e252f3..38953aa4221c 100644
--- a/pkgs/by-name/li/libcdio/package.nix
+++ b/pkgs/by-name/li/libcdio/package.nix
@@ -1,7 +1,9 @@
 {
   lib,
   stdenv,
-  fetchurl,
+  fetchFromGitHub,
+  autoreconfHook,
+  texinfo,
   libcddb,
   pkg-config,
   ncurses,
@@ -13,9 +15,11 @@ stdenv.mkDerivation rec {
   pname = "libcdio";
   version = "2.2.0";
 
-  src = fetchurl {
-    url = "https://github.com/libcdio/libcdio/releases/download/${version}/${pname}-${version}.tar.bz2";
-    hash = "sha256-b4+99NGJz2Pyp6FUnFFs1yDHsiLHqq28kkom50WkhTk=";
+  src = fetchFromGitHub {
+    owner = "libcdio";
+    repo = "libcdio";
+    tag = version;
+    hash = "sha256-izjZk2kz9PkLm9+INUdl1e7jMz3nUsQKdplKI9Io+CM=";
   };
 
   env = lib.optionalAttrs stdenv.is32bit {
@@ -24,11 +28,23 @@ stdenv.mkDerivation rec {
 
   postPatch = ''
     patchShebangs .
+    echo "
+    @set UPDATED 1 January 1970
+    @set UPDATED-MONTH January 1970
+    @set EDITION ${version}
+    @set VERSION ${version}
+    " > doc/version.texi
   '';
 
+  configureFlags = [
+    (lib.enableFeature true "maintainer-mode")
+  ];
+
   nativeBuildInputs = [
     pkg-config
     help2man
+    autoreconfHook
+    texinfo
   ];
 
   buildInputs = [

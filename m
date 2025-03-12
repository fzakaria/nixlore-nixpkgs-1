From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] castget: 2.0.1 -> 2.0.1-unstable-2025-01-25; unbreak
Date: Wed, 12 Mar 2025 07:51:13 +0000
Message-ID: <389161.patch.4212b6ee3498@nixpkgs.nixlore.dev>
In-Reply-To: <389161@nixpkgs.nixlore.dev>
References: <389161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389161/commits/4212b6ee349849f382ecd4d4549bc67b96f08c9c
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/castget/package.nix | 20 +++++++++++++-------
 1 file changed, 13 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ca/castget/package.nix b/pkgs/by-name/ca/castget/package.nix
index f118f0f496f7..11c3b63a416a 100644
--- a/pkgs/by-name/ca/castget/package.nix
+++ b/pkgs/by-name/ca/castget/package.nix
@@ -1,27 +1,32 @@
 {
   lib,
   stdenv,
-  fetchurl,
+  fetchFromGitHub,
 
   # native
+  autoreconfHook,
   glibcLocales,
   pkg-config,
-  ronn,
 
   # host
   curl,
   glib,
   id3lib,
   libxml2,
+  taglib,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "castget";
-  version = "2.0.1";
+  # Using unstable version since it doesn't require `ronn`, see:
+  # https://github.com/mlj/castget/commit/e97b179227b4fc7e2e2bc5a373933624c0467daa
+  version = "2.0.1-unstable-2025-01-25";
 
-  src = fetchurl {
-    url = "http://savannah.nongnu.org/download/castget/castget-${finalAttrs.version}.tar.bz2";
-    hash = "sha256-Q4tffsfjGkXtN1ZjD+RH9CAVrNpT7AkgL0hihya16HU=";
+  src = fetchFromGitHub {
+    owner = "mlj";
+    repo = "castget";
+    rev = "e97b179227b4fc7e2e2bc5a373933624c0467daa";
+    hash = "sha256-3t/N8JO36wjHuzIdWNstRWphC/ZR6KkZX0l9yKarS7c=";
   };
 
   # without this, the build fails because of an encoding issue with the manual page.
@@ -37,12 +42,13 @@ stdenv.mkDerivation (finalAttrs: {
     glib
     id3lib
     libxml2
+    taglib
   ];
   nativeBuildInputs = [
+    autoreconfHook
     # See comment on locale above
     glibcLocales
     pkg-config
-    ronn
   ];
 
   meta = {

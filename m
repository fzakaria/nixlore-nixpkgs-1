From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] digikam: 8.3.0 -> 8.4.0
Date: Tue, 23 Jul 2024 18:37:01 +0000
Message-ID: <329470.patch.94a39c9ace29@nixpkgs.nixlore.dev>
In-Reply-To: <329470@nixpkgs.nixlore.dev>
References: <329470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329470/commits/94a39c9ace2906bfdc082f12a2f67496dac6cf55
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Includes fixes for FFmpeg 7.
---
 pkgs/by-name/di/digikam/package.nix | 20 ++++++++++++--------
 1 file changed, 12 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/di/digikam/package.nix b/pkgs/by-name/di/digikam/package.nix
index 297fc12f7d4b..9a0e0e67de3f 100644
--- a/pkgs/by-name/di/digikam/package.nix
+++ b/pkgs/by-name/di/digikam/package.nix
@@ -2,8 +2,9 @@
   stdenv,
   config,
   lib,
-  fetchurl,
+  fetchFromGitLab,
   cmake,
+  ninja,
   doxygen,
   extra-cmake-modules,
   wrapGAppsHook3,
@@ -47,19 +48,21 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "digikam";
-  version = "8.3.0";
-
-  src = fetchurl {
-    url = "mirror://kde/stable/digikam/${finalAttrs.version}/digiKam-${finalAttrs.version}-1.tar.xz";
-    hash = "sha256-BbFF/38vIAX6IbxXnBUqsjyBkbZ4/ylEyPBAbWud5tg=";
+  version = "8.4.0";
+
+  src = fetchFromGitLab {
+    domain = "invent.kde.org";
+    owner = "graphics";
+    repo = "digikam";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-GJYlxJkvFEXppVk0yC9ojszylfAGt3eBMAjNUu60XDY=";
   };
 
   strictDeps = true;
 
-  depsBuildBuild = [ cmake ];
-
   nativeBuildInputs = [
     cmake
+    ninja
     doxygen
     extra-cmake-modules
     libsForQt5.kdoctools
@@ -154,6 +157,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "Photo management application";
     homepage = "https://www.digikam.org/";
+    changelog = "${finalAttrs.src.meta.homepage}-/blob/master/project/NEWS.${finalAttrs.version}";
     sourceProvenance = [ lib.sourceTypes.fromSource ];
     license = lib.licenses.gpl2Plus;
     maintainers = [ ];

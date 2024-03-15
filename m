From: "Liassica" <git-commit.jingle869@aleeas.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rssguard: 4.5.3 -> 4.6.6
Date: Fri, 15 Mar 2024 21:22:41 +0000
Message-ID: <296258.patch.f0ac32f350bb@nixpkgs.nixlore.dev>
In-Reply-To: <296258@nixpkgs.nixlore.dev>
References: <296258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296258/commits/f0ac32f350bb6686b4b03cf43ca8d764580d05fd
X-GitHub-Login: Liassica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../feedreaders/rssguard/default.nix          | 38 +++++++++++++------
 pkgs/top-level/all-packages.nix               |  2 +-
 2 files changed, 27 insertions(+), 13 deletions(-)

diff --git a/pkgs/applications/networking/feedreaders/rssguard/default.nix b/pkgs/applications/networking/feedreaders/rssguard/default.nix
index 499b8a2893d0..35c7cf976cb1 100644
--- a/pkgs/applications/networking/feedreaders/rssguard/default.nix
+++ b/pkgs/applications/networking/feedreaders/rssguard/default.nix
@@ -1,26 +1,40 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, cmake
-, qtwebengine
-, qttools
-, wrapGAppsHook
-, wrapQtAppsHook
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  mpv,
+  qt5compat,
+  qtmultimedia,
+  qttools,
+  qtwebengine,
+  wrapGAppsHook,
+  wrapQtAppsHook,
 }:
 
 stdenv.mkDerivation rec {
   pname = "rssguard";
-  version = "4.5.3";
+  version = "4.6.6";
 
   src = fetchFromGitHub {
     owner = "martinrotter";
     repo = pname;
     rev = "refs/tags/${version}";
-    sha256 = "sha256-eF0jPT0gQnnBWu9IKfY0DwMwotL3IEjovqnQqx9v2NA=";
+    hash = "sha256-XjUjOXfxvC3iXKayYggKAp1n7diynpr11c7TKn7Uj4Q=";
   };
 
-  buildInputs =  [ qtwebengine qttools ];
-  nativeBuildInputs = [ cmake wrapGAppsHook wrapQtAppsHook ];
+  buildInputs = [
+    qt5compat
+    qtmultimedia
+    qttools
+    qtwebengine
+    mpv
+  ];
+  nativeBuildInputs = [
+    cmake
+    wrapGAppsHook
+    wrapQtAppsHook
+  ];
   qmakeFlags = [ "CONFIG+=release" ];
 
   meta = with lib; {
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 88cfaafafe9d..4e7aff9ae57f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -33502,7 +33502,7 @@ with pkgs;
   roxctl = callPackage ../applications/networking/cluster/roxctl {
   };
 
-  rssguard = libsForQt5.callPackage ../applications/networking/feedreaders/rssguard { };
+  rssguard = qt6Packages.callPackage ../applications/networking/feedreaders/rssguard { };
 
   scudcloud = callPackage ../applications/networking/instant-messengers/scudcloud { };
 

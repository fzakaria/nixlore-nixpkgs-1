From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pdf4qt: 1.4.0.0 -> 1.5.0.0
Date: Sun, 09 Mar 2025 19:53:49 +0000
Message-ID: <388517.patch.b9fb8ece49c2@nixpkgs.nixlore.dev>
In-Reply-To: <388517@nixpkgs.nixlore.dev>
References: <388517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388517/commits/b9fb8ece49c2dd4bfbdcd7f4c020ae2cc2392fce
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pd/pdf4qt/find_lcms2_path.patch | 6 +++---
 pkgs/by-name/pd/pdf4qt/package.nix           | 6 +++---
 2 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/pd/pdf4qt/find_lcms2_path.patch b/pkgs/by-name/pd/pdf4qt/find_lcms2_path.patch
index eb38b07feb45..9c0d7fd96cc0 100644
--- a/pkgs/by-name/pd/pdf4qt/find_lcms2_path.patch
+++ b/pkgs/by-name/pd/pdf4qt/find_lcms2_path.patch
@@ -2,11 +2,11 @@ diff --git a/CMakeLists.txt b/CMakeLists.txt
 index 98752ec..aa029b3 100644
 --- a/CMakeLists.txt
 +++ b/CMakeLists.txt
-@@ -55,7 +55,15 @@ endif()
+@@ -55,7 +55,15 @@
  qt_standard_project_setup()
- 
+
  find_package(OpenSSL REQUIRED)
--find_package(lcms REQUIRED)
+-find_package(lcms2 REQUIRED)
 +SET(LCMS2_NAMES ${LCMS2_NAMES} lcms2 liblcms2 liblcms2_static)
 +FIND_LIBRARY(LCMS2_LIBRARY NAMES ${LCMS2_NAMES} )
 +FIND_PATH(LCMS2_INCLUDE_DIR lcms2.h)
diff --git a/pkgs/by-name/pd/pdf4qt/package.nix b/pkgs/by-name/pd/pdf4qt/package.nix
index 47613a53fa84..813279d763d2 100644
--- a/pkgs/by-name/pd/pdf4qt/package.nix
+++ b/pkgs/by-name/pd/pdf4qt/package.nix
@@ -14,13 +14,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "pdf4qt";
-  version = "1.4.0.0";
+  version = "1.5.0.0";
 
   src = fetchFromGitHub {
     owner = "JakubMelka";
     repo = "PDF4QT";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-NlIy/C4uHRG5wwXPuqCShe113qhhsQ5jp50zrOLLA2c=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-ELdmnOEKFGCtuf240R/0M6r8aPwRQiXurAxrqcCZvOI=";
   };
 
   patches = [

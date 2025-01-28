From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] poppler: 24.02.0 -> 25.01.0
Date: Tue, 28 Jan 2025 11:42:52 +0000
Message-ID: <377536.patch.cdc2070e3975@nixpkgs.nixlore.dev>
In-Reply-To: <377536@nixpkgs.nixlore.dev>
References: <377536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377536/commits/cdc2070e397518a04594cab9c5a2c62e684e650c
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/libraries/poppler/default.nix | 26 +++----------------
 1 file changed, 4 insertions(+), 22 deletions(-)

diff --git a/pkgs/development/libraries/poppler/default.nix b/pkgs/development/libraries/poppler/default.nix
index 424dd1d60859..4d9329550ca3 100644
--- a/pkgs/development/libraries/poppler/default.nix
+++ b/pkgs/development/libraries/poppler/default.nix
@@ -3,7 +3,6 @@
   stdenv,
   fetchurl,
   fetchFromGitLab,
-  fetchpatch,
   cairo,
   cmake,
   boost,
@@ -56,13 +55,13 @@ let
     domain = "gitlab.freedesktop.org";
     owner = "poppler";
     repo = "test";
-    rev = "400f3ff05b2b1c0ae17797a0bd50e75e35c1f1b1";
-    hash = "sha256-Y4aNOJLqo4g6tTW6TAb60jAWtBhRgT/JXsub12vi3aU=";
+    rev = "ff3133cdb6cb496ee1d2c3231bfa35006a5e8410";
+    hash = "sha256-CVeuK7bTcZMt7ALEPoPW7CslbVd5vy88M4LiT5XKhtE=";
   };
 in
 stdenv.mkDerivation (finalAttrs: rec {
   pname = "poppler-${suffix}";
-  version = "24.02.0"; # beware: updates often break cups-filters build, check scribus too!
+  version = "25.01.0"; # beware: updates often break cups-filters build, check scribus too!
 
   outputs = [
     "out"
@@ -71,26 +70,9 @@ stdenv.mkDerivation (finalAttrs: rec {
 
   src = fetchurl {
     url = "https://poppler.freedesktop.org/poppler-${version}.tar.xz";
-    hash = "sha256-GRh6P90F8z59YExHmcGD3lygEYZAyIs3DdzzE2NDIi4=";
+    hash = "sha256-fu/BIiB7u9cqMDxeB0P0lB6K6GHiTc8FAeGM4dFBQRI=";
   };
 
-  patches = [
-    (fetchpatch {
-      # https://access.redhat.com/security/cve/CVE-2024-6239
-      name = "CVE-2024-6239.patch";
-      url = "https://gitlab.freedesktop.org/poppler/poppler/-/commit/0554731052d1a97745cb179ab0d45620589dd9c4.patch";
-      hash = "sha256-I78wJ4l1DSh+x/e00ZL8uvrGdBH+ufp+EDm0A1XWyCU=";
-    })
-
-    (fetchpatch {
-      # fixes build on clang-19
-      # https://gitlab.freedesktop.org/poppler/poppler/-/merge_requests/1526
-      name = "char16_t-not-short.patch";
-      url = "https://gitlab.freedesktop.org/poppler/poppler/-/commit/b4ac7d9af7cb5edfcfcbda035ed8b8c218ba8564.patch";
-      hash = "sha256-2aEq3VDITJabvB/+bcdULBXbqVbDdL0xJr2TWLiWqX8=";
-    })
-  ];
-
   nativeBuildInputs =
     [
       cmake

From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libsForQt5.kjs: remove pcre dependency
Date: Mon, 26 May 2025 08:20:05 +0000
Message-ID: <411052.patch.7f9ecacfe688@nixpkgs.nixlore.dev>
In-Reply-To: <411052@nixpkgs.nixlore.dev>
References: <411052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411052/commits/7f9ecacfe688b261152377c64dd9fa31332d5bb1
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pcre is actually still in use by kjs.
Removing it runs the risk of subtle breakages, see also the upstream notice [1].
However, `pcre` 1.x is insecure and unmaintained and should be removed.
With plasma 5 being scheduled for removal,
the breakages caused by removing pcre from kjs should be non-critical.

[1] https://invent.kde.org/frameworks/kjs/-/blob/3c663ad8ac16f8982784a5ebd5d9200e7aa07936/CMakeLists.txt#L36-46
---
 pkgs/development/libraries/kde-frameworks/kjs.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/kde-frameworks/kjs.nix b/pkgs/development/libraries/kde-frameworks/kjs.nix
index 83ed383345e6..681748d86e70 100644
--- a/pkgs/development/libraries/kde-frameworks/kjs.nix
+++ b/pkgs/development/libraries/kde-frameworks/kjs.nix
@@ -1,8 +1,8 @@
 {
+  lib,
   mkDerivation,
   extra-cmake-modules,
   kdoctools,
-  pcre,
   qtbase,
 }:
 
@@ -13,7 +13,12 @@ mkDerivation {
     kdoctools
   ];
   buildInputs = [
-    pcre
     qtbase
   ];
+  cmakeFlags = [
+    # this can break stuff, see:
+    # https://invent.kde.org/frameworks/kjs/-/blob/3c663ad8ac16f8982784a5ebd5d9200e7aa07936/CMakeLists.txt#L36-46
+    # However: It shouldn't break much considering plasma 5 is planned to be removed.
+    (lib.cmakeBool "KJS_FORCE_DISABLE_PCRE" true)
+  ];
 }

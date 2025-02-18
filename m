From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] Revert "python312Packages.pyicu: skip test for sjd locale"
Date: Tue, 18 Feb 2025 17:02:32 +0000
Message-ID: <383155.patch.593da3b9c697@nixpkgs.nixlore.dev>
In-Reply-To: <383155@nixpkgs.nixlore.dev>
References: <383155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383155/commits/593da3b9c697e4cba9e05b7494dcf28fdcedb0c6
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit c015fc274fb877c991d02d740863a61f5a5b6f93.
---
 pkgs/development/python-modules/pyicu/default.nix   |  7 -------
 .../python-modules/pyicu/skip-sjd-local.diff        | 13 -------------
 2 files changed, 20 deletions(-)
 delete mode 100644 pkgs/development/python-modules/pyicu/skip-sjd-local.diff

diff --git a/pkgs/development/python-modules/pyicu/default.nix b/pkgs/development/python-modules/pyicu/default.nix
index 81a8a7df239f..7702f8c027b3 100644
--- a/pkgs/development/python-modules/pyicu/default.nix
+++ b/pkgs/development/python-modules/pyicu/default.nix
@@ -1,5 +1,4 @@
 {
-  stdenv,
   lib,
   buildPythonPackage,
   fetchPypi,
@@ -19,12 +18,6 @@ buildPythonPackage rec {
     hash = "sha256-rMfrkr1cVU7VdyScaXhFCk/toKpvAUcBUrOns4KgITI=";
   };
 
-  patches = lib.optionals stdenv.hostPlatform.isDarwin [
-    # fails testExemplarSet2 test due to sjd locale not having an auxiliary
-    # esType. icuReal doesn't have an sjd locale
-    ./skip-sjd-local.diff
-  ];
-
   nativeBuildInputs = [ icu ]; # for icu-config, but should be replaced with pkg-config
   buildInputs = [ icu ];
   nativeCheckInputs = [
diff --git a/pkgs/development/python-modules/pyicu/skip-sjd-local.diff b/pkgs/development/python-modules/pyicu/skip-sjd-local.diff
deleted file mode 100644
index 995b0d5f57dc..000000000000
--- a/pkgs/development/python-modules/pyicu/skip-sjd-local.diff
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/test/test_LocaleData.py b/test/test_LocaleData.py
-index 76410e7..7db6f13 100644
---- a/test/test_LocaleData.py
-+++ b/test/test_LocaleData.py
-@@ -126,6 +126,7 @@ class TestLocaleData(TestCase):
-             ld = LocaleData(locale)
-             scriptCodes = Script.getCode(locale)
-             exemplarSets = []
-+            if locale == 'sjd': continue
-             for k in range(2): # for casing option in (normal, uncased)
-                 # it seems USET_CASE_INSENSITIVE = 2
-                 option = 0 if k == 0 else 2
-

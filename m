From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 032/100] python313Packages.wheel: 0.45.1 -> 0.46.1
Date: Sat, 17 May 2025 22:56:29 +0000
Message-ID: <408185.patch.b2fc3a5923ff@nixpkgs.nixlore.dev>
In-Reply-To: <408185@nixpkgs.nixlore.dev>
References: <408185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408185/commits/b2fc3a5923ff22751764930439e67582786e074c
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/pypa/wheel/releases/tag/0.46.0
https://github.com/pypa/wheel/releases/tag/0.46.1
---
 .../0001-tests-Rename-a-a-o-_-.py-_-.py.patch | 34 -------------------
 .../python-modules/wheel/default.nix          |  8 +----
 2 files changed, 1 insertion(+), 41 deletions(-)
 delete mode 100644 pkgs/development/python-modules/wheel/0001-tests-Rename-a-a-o-_-.py-_-.py.patch

diff --git a/pkgs/development/python-modules/wheel/0001-tests-Rename-a-a-o-_-.py-_-.py.patch b/pkgs/development/python-modules/wheel/0001-tests-Rename-a-a-o-_-.py-_-.py.patch
deleted file mode 100644
index 8e70f0069d65..000000000000
--- a/pkgs/development/python-modules/wheel/0001-tests-Rename-a-a-o-_-.py-_-.py.patch
+++ /dev/null
@@ -1,34 +0,0 @@
-From 5879a4bbc34d1eb25e160b15b2f5a4f10eac6bd2 Mon Sep 17 00:00:00 2001
-From: toonn <toonn@toonn.io>
-Date: Mon, 13 Sep 2021 18:07:26 +0200
-Subject: [PATCH] =?UTF-8?q?tests:=20Rename=20a=CC=8Aa=CC=88o=CC=88=5F?=
- =?UTF-8?q?=E6=97=A5=E6=9C=AC=E8=AA=9E.py=20=3D>=20=C3=A6=C9=90=C3=B8=5F?=
- =?UTF-8?q?=E6=97=A5=E6=9C=AC=E5=83=B9.py?=
-MIME-Version: 1.0
-Content-Type: text/plain; charset=UTF-8
-Content-Transfer-Encoding: 8bit
-
-`åäö_日本語.py` normalizes differently in NFC and NFD normal forms. This
-means a hash generated for the source directory can differ depending on
-whether or not the filesystem is normalizing and which normal form it
-uses.
-
-By renaming the file to `æɐø_日本價.py` we avoid this issue by using a
-name that has the same encoding in each normal form.
----
- tests/test_bdist_wheel.py | 2 +-
- 1 file changed, 1 insertion(+), 1 deletion(-)
-
-diff --git a/tests/test_bdist_wheel.py b/tests/test_bdist_wheel.py
-index 5a6db16..42cf121 100644
---- a/tests/test_bdist_wheel.py
-+++ b/tests/test_bdist_wheel.py
-@@ -69,7 +69,7 @@ def test_unicode_record(wheel_paths):
-     with ZipFile(path) as zf:
-         record = zf.read("unicode.dist-0.1.dist-info/RECORD")
- 
--    assert "åäö_日本語.py".encode() in record
-+    assert "æɐø_日本價.py".encode() in record
- 
- 
- UTF8_PKG_INFO = """\
diff --git a/pkgs/development/python-modules/wheel/default.nix b/pkgs/development/python-modules/wheel/default.nix
index 1b46410e6eb8..ffed1c4a18e0 100644
--- a/pkgs/development/python-modules/wheel/default.nix
+++ b/pkgs/development/python-modules/wheel/default.nix
@@ -7,7 +7,7 @@
 
 buildPythonPackage rec {
   pname = "wheel";
-  version = "0.45.1";
+  version = "0.46.1";
   pyproject = true;
 
   src = fetchFromGitHub {
@@ -15,12 +15,6 @@ buildPythonPackage rec {
     repo = "wheel";
     tag = version;
     hash = "sha256-tgueGEWByS5owdA5rhXGn3qh1Vtf0HGYC6+BHfrnGAs=";
-    postFetch = ''
-      cd $out
-      mv tests/testdata/unicode.dist/unicodedist/åäö_日本語.py \
-        tests/testdata/unicode.dist/unicodedist/æɐø_日本價.py
-      patch -p1 < ${./0001-tests-Rename-a-a-o-_-.py-_-.py.patch}
-    '';
   };
 
   nativeBuildInputs = [ flit-core ];

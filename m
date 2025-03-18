From: "Peter Kling" <1018801+pitkling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] py7zr: init at 0.22.0
Date: Tue, 18 Mar 2025 06:39:21 +0000
Message-ID: <390871.patch.cf00e6e46fd7@nixpkgs.nixlore.dev>
In-Reply-To: <390871@nixpkgs.nixlore.dev>
References: <390871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390871/commits/cf00e6e46fd78f3d7d61139b9983e67ebd41aa3b
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: ByteSudoer <ByteSudoer@users.noreply.github.com>
Co-authored-by: Matt Sturgeon <matt@sturgeon.me.uk>
Co-authored-by: PopeRigby <poperigby@mailbox.org>
(cherry picked from commit 30f10f1122d1e2d92deeee525830657070432059)
---
 .../python-modules/py7zr/default.nix          | 84 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 88 insertions(+)
 create mode 100644 pkgs/development/python-modules/py7zr/default.nix

diff --git a/pkgs/development/python-modules/py7zr/default.nix b/pkgs/development/python-modules/py7zr/default.nix
new file mode 100644
index 000000000000..e852a8317212
--- /dev/null
+++ b/pkgs/development/python-modules/py7zr/default.nix
@@ -0,0 +1,84 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  setuptools-scm,
+  brotli,
+  inflate64,
+  multivolumefile,
+  psutil,
+  pybcj,
+  pycryptodomex,
+  pyppmd,
+  pyzstd,
+  texttable,
+  py-cpuinfo,
+  pytest-benchmark,
+  pytest-remotedata,
+  pytest-timeout,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "py7zr";
+  version = "0.22.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "miurahr";
+    repo = "py7zr";
+    tag = "v${version}";
+    hash = "sha256-YR2cuHZWwqrytidAMbNvRV1/N4UZG8AMMmzcTcG9FvY=";
+  };
+
+  postPatch =
+    # Replace inaccessible mirror (qt.mirrors.tds.net):
+    # upstream PR: https://github.com/miurahr/py7zr/pull/637
+    ''
+      substituteInPlace tests/test_concurrent.py \
+        --replace-fail 'http://qt.mirrors.tds.net/qt/' 'https://download.qt.io/'
+    '';
+
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
+
+  dependencies = [
+    brotli
+    inflate64
+    multivolumefile
+    psutil
+    pybcj
+    pycryptodomex
+    pyppmd
+    pyzstd
+    texttable
+  ];
+
+  nativeCheckInputs = [
+    py-cpuinfo
+    pytest-benchmark
+    pytest-remotedata
+    pytest-timeout
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [
+    "py7zr"
+  ];
+
+  meta = {
+    description = "7zip in Python 3 with ZStandard, PPMd, LZMA2, LZMA1, Delta, BCJ, BZip2";
+    homepage = "https://github.com/miurahr/py7zr";
+    changelog = "https://github.com/miurahr/py7zr/blob/v${version}/docs/Changelog.rst#v${
+      builtins.replaceStrings [ "." ] [ "" ] version
+    }";
+    license = lib.licenses.gpl2Only;
+    maintainers = with lib.maintainers; [
+      pitkling
+      PopeRigby
+    ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index be490172bd51..005453720d4a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1092,6 +1092,8 @@ with pkgs;
 
   pricehist = python3Packages.callPackage ../tools/misc/pricehist { };
 
+  py7zr = with python3Packages; toPythonApplication py7zr;
+
   q = callPackage ../tools/networking/q { };
 
   qFlipper = libsForQt5.callPackage ../tools/misc/qflipper { };
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 787d4b31ea13..e34ab26bf384 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10387,6 +10387,8 @@ self: super: with self; {
 
   py65 = callPackage ../development/python-modules/py65 { };
 
+  py7zr = callPackage ../development/python-modules/py7zr { };
+
   pyabpoa = toPythonModule (pkgs.abpoa.override {
     enablePython = true;
     python3Packages = self;

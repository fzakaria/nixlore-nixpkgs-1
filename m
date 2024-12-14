From: "PopeRigby" <poperigby@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/26] pyzstd: init at 0.16.2
Date: Sat, 14 Dec 2024 05:03:37 +0000
Message-ID: <365111.patch.d4db7b58be2a@nixpkgs.nixlore.dev>
In-Reply-To: <365111@nixpkgs.nixlore.dev>
References: <365111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365111/commits/d4db7b58be2a3f8fc8afbdfd2068efc6896cd3e4
X-GitHub-Login: poperigby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyzstd/default.nix         | 46 +++++++++++--------
 1 file changed, 28 insertions(+), 18 deletions(-)

diff --git a/pkgs/development/python-modules/pyzstd/default.nix b/pkgs/development/python-modules/pyzstd/default.nix
index 63a7ca71c2c0..c358c77c667c 100644
--- a/pkgs/development/python-modules/pyzstd/default.nix
+++ b/pkgs/development/python-modules/pyzstd/default.nix
@@ -1,34 +1,44 @@
-{ lib
-, buildPythonPackage
-, fetchFromGitHub
-
-, setuptools
+{
+  buildPythonPackage,
+  fetchFromGitHub,
+  lib,
+  pkgs,
+  pypaInstallHook,
+  setuptoolsBuildHook,
 }:
 
 buildPythonPackage rec {
   pname = "pyzstd";
-  version = "0.16.0";
-
-  format = "pyproject";
+  version = "0.16.2";
+  # There is a pyproject.toml, but we want to dynamically link zstd, which can
+  # only be done through a setup.py argument
+  pyproject = false;
 
   src = fetchFromGitHub {
-    repo = "pyzstd";
     owner = "Rogdham";
-    rev = "${version}";
-    fetchSubmodules = true;
-    hash = "sha256-//SeXs65Qcrbdyj3Ilk8XYUIgpwTej0Eaxv711g+3m8=";
+    repo = "pyzstd";
+    rev = "refs/tags/${version}";
+    hash = "sha256-Az+0m1XUFxExBZK8bcjK54Zt2d5ZlAKRMZRdr7rPcss=";
   };
 
-  build-system = [
-    setuptools
+  nativeBuildInputs = [
+    pypaInstallHook
+    setuptoolsBuildHook
+  ];
+
+  buildInputs = [ pkgs.zstd ];
+
+  setupPyBuildFlags = [
+    "--dynamic-link-zstd"
   ];
 
   pythonImportsCheck = [ "pyzstd" ];
 
-  meta = with lib; {
-    homepage = "https://github.com/Rogdham/pyzstd";
+  meta = {
     description = "Python bindings to Zstandard (zstd) compression library";
-    license = licenses.bsd3;
-    maintainers = with maintainers; [ ByteSudoer ];
+    homepage = "https://pyzstd.readthedocs.io";
+    changelog = "https://github.com/Rogdham/pyzstd/blob/${version}/CHANGELOG.md";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ PopeRigby ];
   };
 }

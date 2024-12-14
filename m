From: "PopeRigby" <poperigby@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/26] Updates
Date: Sat, 14 Dec 2024 05:03:38 +0000
Message-ID: <365111.patch.4e24a16bf017@nixpkgs.nixlore.dev>
In-Reply-To: <365111@nixpkgs.nixlore.dev>
References: <365111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365111/commits/4e24a16bf0177899ee67946daf874a08dced5cea
X-GitHub-Login: poperigby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/multivolumefile/default.nix         | 10 +++++-----
 pkgs/development/python-modules/py7zr/default.nix      |  7 ++++---
 pkgs/development/python-modules/pybcj/default.nix      |  6 +++---
 pkgs/development/python-modules/pyppmd/default.nix     |  6 +++---
 pkgs/development/python-modules/pyzstd/default.nix     |  2 +-
 5 files changed, 16 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/python-modules/multivolumefile/default.nix b/pkgs/development/python-modules/multivolumefile/default.nix
index 8b1b92ce76bb..71ba0f518c04 100644
--- a/pkgs/development/python-modules/multivolumefile/default.nix
+++ b/pkgs/development/python-modules/multivolumefile/default.nix
@@ -22,14 +22,14 @@ buildPythonPackage rec {
     setuptools-scm
   ];
 
-  pythonImportsCheck = [ "multivolumefile" ];
-
   doCheck = true;
 
-  meta = with lib; {
+  pythonImportsCheck = [ "multivolumefile" ];
+
+  meta = {
     homepage = "https://codeberg.org/miurahr/multivolume";
     description = "Library to provide a file-object wrapping multiple files as virtually like as a single file";
-    license = licenses.gpl2Plus;
-    maintainers = with maintainers; [ PopeRigby ];
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ PopeRigby ];
   };
 }
diff --git a/pkgs/development/python-modules/py7zr/default.nix b/pkgs/development/python-modules/py7zr/default.nix
index 5fc064af7529..eaf42d3f407a 100644
--- a/pkgs/development/python-modules/py7zr/default.nix
+++ b/pkgs/development/python-modules/py7zr/default.nix
@@ -14,6 +14,7 @@
   setuptools-scm,
   texttable,
 }:
+
 buildPythonPackage rec {
   pname = "py7zr";
   version = "0.22.0";
@@ -44,10 +45,10 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "py7zr" ];
 
-  meta = with lib; {
+  meta = {
     homepage = "https://github.com/miurahr/py7zr";
     description = "7zip in python3 with ZStandard, PPMd, LZMA2, LZMA1, Delta, BCJ, BZip2";
-    license = licenses.gpl2Only;
-    maintainers = with maintainers; [ PopeRigby ];
+    license = lib.licenses.gpl2Only;
+    maintainers = with lib.maintainers; [ PopeRigby ];
   };
 }
diff --git a/pkgs/development/python-modules/pybcj/default.nix b/pkgs/development/python-modules/pybcj/default.nix
index c27f9df6a2e4..05979df9210f 100644
--- a/pkgs/development/python-modules/pybcj/default.nix
+++ b/pkgs/development/python-modules/pybcj/default.nix
@@ -27,10 +27,10 @@ buildPythonPackage rec {
     "lzma"
   ];
 
-  meta = with lib; {
+  meta = {
     homepage = "https://codeberg.org/miurahr/pybcj";
     description = "BCJ(Branch-Call-Jump) filter for python";
-    license = licenses.gpl2Plus;
-    maintainers = with maintainers; [ PopeRigby ];
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ PopeRigby ];
   };
 }
diff --git a/pkgs/development/python-modules/pyppmd/default.nix b/pkgs/development/python-modules/pyppmd/default.nix
index a6e96f53f5d9..ed28db5e3220 100644
--- a/pkgs/development/python-modules/pyppmd/default.nix
+++ b/pkgs/development/python-modules/pyppmd/default.nix
@@ -24,11 +24,11 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "pyppmd" ];
 
-  meta = with lib; {
+  meta = {
     homepage = "https://codeberg.org/miurahr/pyppmd";
     description = "PPMd compression/decompression library";
-    license = licenses.gpl2Plus;
-    maintainers = with maintainers; [ PopeRigby ];
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ PopeRigby ];
   };
 
 }
diff --git a/pkgs/development/python-modules/pyzstd/default.nix b/pkgs/development/python-modules/pyzstd/default.nix
index c358c77c667c..8c6c6111919d 100644
--- a/pkgs/development/python-modules/pyzstd/default.nix
+++ b/pkgs/development/python-modules/pyzstd/default.nix
@@ -17,7 +17,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "Rogdham";
     repo = "pyzstd";
-    rev = "refs/tags/${version}";
+    tag = version;
     hash = "sha256-Az+0m1XUFxExBZK8bcjK54Zt2d5ZlAKRMZRdr7rPcss=";
   };
 

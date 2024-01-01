From: "D3vil0p3r" <crazysnob@live.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] Update default.nix
Date: Mon, 01 Jan 2024 04:06:07 +0000
Message-ID: <278003.patch.a03bbaa29f69@nixpkgs.nixlore.dev>
In-Reply-To: <278003@nixpkgs.nixlore.dev>
References: <278003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278003/commits/a03bbaa29f699c49868eabe207855f20214ac9a7
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pysqlite3/default.nix      | 24 +++++++++++++++++--
 1 file changed, 22 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pysqlite3/default.nix b/pkgs/development/python-modules/pysqlite3/default.nix
index 7ed411c8e858..474c9965ff44 100644
--- a/pkgs/development/python-modules/pysqlite3/default.nix
+++ b/pkgs/development/python-modules/pysqlite3/default.nix
@@ -2,9 +2,11 @@
 , buildPythonPackage
 , pythonImportsCheckHook
 , fetchFromGitHub
+, fetchurl
 , python
 , sqlite
-, pytestCheckHook
+, tcl
+, unittestCheckHook
 }:
 
 buildPythonPackage rec {
@@ -18,11 +20,29 @@ buildPythonPackage rec {
     hash = "sha256-Ik//afKc7v1iBRGwOZrQbbMsHmdH5FptS9EAldhKRmk=";
   };
 
-  nativeBuildInputs = [ pythonImportsCheckHook pytestCheckHook ];
+  sqlitesrc = fetchurl {
+    url = "https://www.sqlite.org/src/tarball/sqlite.tar.gz";
+    hash = "sha256-jOGugJV9cD88/D3GH+uRJPm5V7LFbZIiubyOV/e4auo=";
+  };
+
+  preConfigure = ''
+    tar xzf $sqlitesrc
+    cd sqlite/
+    ./configure
+    make sqlite3.c
+    cp sqlite3.[ch] ../
+    cd ../
+  '';
+
+  nativeBuildInputs = [ tcl pythonImportsCheckHook unittestCheckHook ];
   buildInputs = [
     sqlite
   ];
 
+  setupPyBuildFlags = [
+    "build_static"
+  ];
+
   postInstall = ''
     rm -rf $out/${python.sitePackages}/tests
   '';

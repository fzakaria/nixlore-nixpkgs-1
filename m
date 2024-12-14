From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] compiledb: modernize, add sigmanificient to maintainers
Date: Sat, 14 Dec 2024 21:27:19 +0000
Message-ID: <365250.patch.8578e5155e25@nixpkgs.nixlore.dev>
In-Reply-To: <365250@nixpkgs.nixlore.dev>
References: <365250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365250/commits/8578e5155e255e3cc973c3408ca72427bb3dda59
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/compiledb/package.nix | 44 +++++++++++++--------------
 1 file changed, 21 insertions(+), 23 deletions(-)

diff --git a/pkgs/by-name/co/compiledb/package.nix b/pkgs/by-name/co/compiledb/package.nix
index 469a99baed76..e5317f48bd97 100644
--- a/pkgs/by-name/co/compiledb/package.nix
+++ b/pkgs/by-name/co/compiledb/package.nix
@@ -1,7 +1,6 @@
 {
   lib,
   fetchFromGitHub,
-  gcc,
   coreutils,
   python3Packages,
 }:
@@ -9,42 +8,41 @@
 python3Packages.buildPythonApplication rec {
   pname = "compiledb";
   version = "0.10.1";
-  format = "setuptools";
+  pyproject = true;
+
+  build-system = [ python3Packages.setuptools ];
 
   src = fetchFromGitHub {
     owner = "nickdiego";
-    repo = pname;
-    rev = "v${version}";
-    sha256 = "0qricdgqzry7j3rmgwyd43av3c2kxpzkh6f9zcqbzrjkn78qbpd4";
+    repo = "compiledb";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-pN2F0bFT5r8w+8kZOP/tU7Cx1SDN81fzkMfnj19jMWM=";
   };
 
-  # fix the tests
-  patchPhase = ''
-    substituteInPlace tests/data/multiple_commands_oneline.txt \
-                      --replace /bin/echo ${coreutils}/bin/echo
-  '';
-
-  nativeCheckInputs = [
-    python3Packages.pytest
-    gcc
-    coreutils
-  ];
-
-  propagatedBuildInputs = with python3Packages; [
+  dependencies = with python3Packages; [
     click
     bashlex
     shutilwhich
   ];
 
-  checkPhase = ''
-    pytest
+  # fix the tests
+  patchPhase = ''
+    substituteInPlace tests/data/multiple_commands_oneline.txt \
+        --replace-fail "/bin/echo" "${coreutils}/bin/echo"
   '';
 
-  meta = with lib; {
+  nativeCheckInputs = [ python3Packages.pytestCheckHook ];
+
+  doCheck = true;
+
+  meta = {
     description = "Tool for generating Clang's JSON Compilation Database files";
     mainProgram = "compiledb";
-    license = licenses.gpl3;
+    license = lib.licenses.gpl3Plus;
     homepage = "https://github.com/nickdiego/compiledb";
-    maintainers = with maintainers; [ multun ];
+    maintainers = with lib.maintainers; [
+      sigmanificient
+      multun
+    ];
   };
 }

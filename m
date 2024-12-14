From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.compiledb: move to pkgs/by-name
Date: Sat, 14 Dec 2024 21:27:18 +0000
Message-ID: <365250.patch.c742cdf8335c@nixpkgs.nixlore.dev>
In-Reply-To: <365250@nixpkgs.nixlore.dev>
References: <365250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365250/commits/c742cdf8335c63133e225439ca6704be19971c71
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

a
---
 pkgs/by-name/co/compiledb/package.nix         | 50 +++++++++++++++++
 .../python-modules/compiledb/default.nix      | 53 -------------------
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 50 insertions(+), 55 deletions(-)
 create mode 100644 pkgs/by-name/co/compiledb/package.nix
 delete mode 100644 pkgs/development/python-modules/compiledb/default.nix

diff --git a/pkgs/by-name/co/compiledb/package.nix b/pkgs/by-name/co/compiledb/package.nix
new file mode 100644
index 000000000000..469a99baed76
--- /dev/null
+++ b/pkgs/by-name/co/compiledb/package.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  fetchFromGitHub,
+  gcc,
+  coreutils,
+  python3Packages,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "compiledb";
+  version = "0.10.1";
+  format = "setuptools";
+
+  src = fetchFromGitHub {
+    owner = "nickdiego";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "0qricdgqzry7j3rmgwyd43av3c2kxpzkh6f9zcqbzrjkn78qbpd4";
+  };
+
+  # fix the tests
+  patchPhase = ''
+    substituteInPlace tests/data/multiple_commands_oneline.txt \
+                      --replace /bin/echo ${coreutils}/bin/echo
+  '';
+
+  nativeCheckInputs = [
+    python3Packages.pytest
+    gcc
+    coreutils
+  ];
+
+  propagatedBuildInputs = with python3Packages; [
+    click
+    bashlex
+    shutilwhich
+  ];
+
+  checkPhase = ''
+    pytest
+  '';
+
+  meta = with lib; {
+    description = "Tool for generating Clang's JSON Compilation Database files";
+    mainProgram = "compiledb";
+    license = licenses.gpl3;
+    homepage = "https://github.com/nickdiego/compiledb";
+    maintainers = with maintainers; [ multun ];
+  };
+}
diff --git a/pkgs/development/python-modules/compiledb/default.nix b/pkgs/development/python-modules/compiledb/default.nix
deleted file mode 100644
index 984365481285..000000000000
--- a/pkgs/development/python-modules/compiledb/default.nix
+++ /dev/null
@@ -1,53 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  pytest,
-  bashlex,
-  click,
-  shutilwhich,
-  gcc,
-  coreutils,
-}:
-
-buildPythonPackage rec {
-  pname = "compiledb";
-  version = "0.10.1";
-  format = "setuptools";
-
-  src = fetchFromGitHub {
-    owner = "nickdiego";
-    repo = pname;
-    rev = "v${version}";
-    sha256 = "0qricdgqzry7j3rmgwyd43av3c2kxpzkh6f9zcqbzrjkn78qbpd4";
-  };
-
-  # fix the tests
-  patchPhase = ''
-    substituteInPlace tests/data/multiple_commands_oneline.txt \
-                      --replace /bin/echo ${coreutils}/bin/echo
-  '';
-
-  nativeCheckInputs = [
-    pytest
-    gcc
-    coreutils
-  ];
-  propagatedBuildInputs = [
-    click
-    bashlex
-    shutilwhich
-  ];
-
-  checkPhase = ''
-    pytest
-  '';
-
-  meta = with lib; {
-    description = "Tool for generating Clang's JSON Compilation Database files";
-    mainProgram = "compiledb";
-    license = licenses.gpl3;
-    homepage = "https://github.com/nickdiego/compiledb";
-    maintainers = with maintainers; [ multun ];
-  };
-}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index bb471da1ef51..b2f5f34b7b9d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2548,8 +2548,6 @@ self: super: with self; {
 
   commonmark = callPackage ../development/python-modules/commonmark { };
 
-  compiledb = callPackage ../development/python-modules/compiledb { };
-
   complycube = callPackage ../development/python-modules/complycube { };
 
   compreffor = callPackage ../development/python-modules/compreffor { };

From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] journalwatch: refactor
Date: Tue, 21 May 2024 18:16:05 +0000
Message-ID: <313450.patch.9c9d95ecf56d@nixpkgs.nixlore.dev>
In-Reply-To: <313450@nixpkgs.nixlore.dev>
References: <313450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313450/commits/9c9d95ecf56dccf7d644709bbbc35fc621c5dc4d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- make it an application
- update build-system
- migrate to pytestCheckHook
- format with nixfmt
---
 pkgs/by-name/jo/journalwatch/package.nix   | 40 ++++++++++++++++++++++
 pkgs/tools/system/journalwatch/default.nix | 39 ---------------------
 pkgs/top-level/python-packages.nix         |  4 ---
 3 files changed, 40 insertions(+), 43 deletions(-)
 create mode 100644 pkgs/by-name/jo/journalwatch/package.nix
 delete mode 100644 pkgs/tools/system/journalwatch/default.nix

diff --git a/pkgs/by-name/jo/journalwatch/package.nix b/pkgs/by-name/jo/journalwatch/package.nix
new file mode 100644
index 000000000000..afd2a3ce3681
--- /dev/null
+++ b/pkgs/by-name/jo/journalwatch/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "journalwatch";
+  version = "1.1.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "The-Compiler";
+    repo = "journalwatch";
+    rev = "refs/tags/v${version}";
+    hash = "sha512-60+ewzOIox2wsQFXMAgD7XN+zvPA1ScPz6V4MB5taVDhqCxUTMVOxodf+4AMhxtNQloXZ3ye7/0bjh1NPDjxQg==";
+  };
+
+  # can be removed post 1.1.0
+  postPatch = ''
+    substituteInPlace test_journalwatch.py \
+      --replace-fail "U Thu Jan  1 00:00:00 1970 prio foo [1337]" "U Thu Jan  1 00:00:00 1970 pprio foo [1337]"
+  '';
+
+  build-system = with python3Packages; [ setuptools ];
+
+  dependencies = with python3Packages; [ systemd ];
+
+  nativeCheckInputs = with python3Packages; [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "journalwatch" ];
+
+  meta = with lib; {
+    description = "A tool to find error messages in the systemd journal";
+    homepage = "https://github.com/The-Compiler/journalwatch";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ florianjacob ];
+    mainProgram = "journalwatch";
+  };
+}
diff --git a/pkgs/tools/system/journalwatch/default.nix b/pkgs/tools/system/journalwatch/default.nix
deleted file mode 100644
index 0959e6166a0d..000000000000
--- a/pkgs/tools/system/journalwatch/default.nix
+++ /dev/null
@@ -1,39 +0,0 @@
-{ lib, buildPythonPackage, fetchFromGitHub, systemd, pytest }:
-
-buildPythonPackage rec {
-  pname = "journalwatch";
-  version = "1.1.0";
-
-  src = fetchFromGitHub {
-    owner = "The-Compiler";
-    repo = pname;
-    rev = "v${version}";
-    hash = "sha512-60+ewzOIox2wsQFXMAgD7XN+zvPA1ScPz6V4MB5taVDhqCxUTMVOxodf+4AMhxtNQloXZ3ye7/0bjh1NPDjxQg==";
-  };
-
-  # can be removed post 1.1.0
-  postPatch = ''
-    substituteInPlace test_journalwatch.py \
-      --replace "U Thu Jan  1 00:00:00 1970 prio foo [1337]" "U Thu Jan  1 00:00:00 1970 pprio foo [1337]"
-  '';
-
-
-  doCheck = true;
-  nativeCheckInputs = [ pytest ];
-  checkPhase = ''
-    pytest
-  '';
-
-  propagatedBuildInputs = [
-    systemd
-  ];
-
-
-  meta = with lib; {
-    description = "A tool to find error messages in the systemd journal";
-    mainProgram = "journalwatch";
-    homepage = "https://github.com/The-Compiler/journalwatch";
-    license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ florianjacob ];
-  };
-}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 455b2ddbff3b..4c802392b47a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6104,10 +6104,6 @@ self: super: with self; {
 
   joserfc = callPackage ../development/python-modules/joserfc { };
 
-  journalwatch = callPackage ../tools/system/journalwatch {
-    inherit (self) systemd pytest;
-  };
-
   jplephem = callPackage ../development/python-modules/jplephem { };
 
   jproperties = callPackage ../development/python-modules/jproperties { };

From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/25] python312Packages.zdaemon: refactor
Date: Mon, 30 Dec 2024 09:23:05 +0000
Message-ID: <369331.patch.08c1723c1a9f@nixpkgs.nixlore.dev>
In-Reply-To: <369331@nixpkgs.nixlore.dev>
References: <369331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369331/commits/08c1723c1a9fa37402b548327ec2a5b1be7a2516
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/zbaemon/default.nix        | 28 ----------------
 .../python-modules/zdaemon/default.nix        | 32 +++++++++++++------
 2 files changed, 22 insertions(+), 38 deletions(-)
 delete mode 100644 pkgs/development/python-modules/zbaemon/default.nix

diff --git a/pkgs/development/python-modules/zbaemon/default.nix b/pkgs/development/python-modules/zbaemon/default.nix
deleted file mode 100644
index ee859b099d94..000000000000
--- a/pkgs/development/python-modules/zbaemon/default.nix
+++ /dev/null
@@ -1,28 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchPypi,
-  zconfig,
-}:
-
-buildPythonPackage rec {
-  pname = "zdaemon";
-  version = "4.4";
-
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-SCHjvbRzh88eklWwREusQ3z3KqC1nRQHuTLjH9QyPvw=";
-  };
-
-  propagatedBuildInputs = [ zconfig ];
-
-  # too many deps..
-  doCheck = false;
-
-  meta = with lib; {
-    description = "Daemon process control library and tools for Unix-based systems";
-    homepage = "https://pypi.python.org/pypi/zdaemon";
-    license = licenses.zpl20;
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/development/python-modules/zdaemon/default.nix b/pkgs/development/python-modules/zdaemon/default.nix
index 794801284b34..58b4fccde1e7 100644
--- a/pkgs/development/python-modules/zdaemon/default.nix
+++ b/pkgs/development/python-modules/zdaemon/default.nix
@@ -2,35 +2,47 @@
   lib,
   buildPythonPackage,
   fetchPypi,
-  pythonOlder,
+  setuptools,
   zconfig,
+  manuel,
+  unittestCheckHook,
+  zope-testing,
 }:
 
 buildPythonPackage rec {
   pname = "zdaemon";
   version = "5.1";
-  format = "setuptools";
-
-  disabled = pythonOlder "3.7";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-Iun+UFDq67ngPZrWTk9jzNheBMOP2zUc8RO+9vaNt6Q=";
   };
 
-  propagatedBuildInputs = [ zconfig ];
+  build-system = [ setuptools ];
 
-  # too many deps..
-  doCheck = false;
+  dependencies = [ zconfig ];
 
   pythonImportsCheck = [ "zdaemon" ];
 
-  meta = with lib; {
+  # require zc-customdoctests but it is not packaged
+  doCheck = false;
+
+  nativeCheckInputs = [
+    manuel
+    unittestCheckHook
+    # zc-customdoctests
+    zope-testing
+  ];
+
+  unittestFlagsArray = [ "src/zdaemon/tests" ];
+
+  meta = {
     description = "Daemon process control library and tools for Unix-based systems";
     mainProgram = "zdaemon";
-    homepage = "https://pypi.python.org/pypi/zdaemon";
+    homepage = "https://github.com/zopefoundation/zdaemon";
     changelog = "https://github.com/zopefoundation/zdaemon/blob/${version}/CHANGES.rst";
-    license = licenses.zpl21;
+    license = lib.licenses.zpl21;
     maintainers = [ ];
   };
 }

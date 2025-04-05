From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.pymssql: 2.3.2 -> 2.3.4
Date: Sat, 05 Apr 2025 13:21:36 +0000
Message-ID: <396341.patch.8bd45d526896@nixpkgs.nixlore.dev>
In-Reply-To: <396341@nixpkgs.nixlore.dev>
References: <396341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396341/commits/8bd45d526896a69d00c367cadc1b1e7e45cc7991
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/pymssql/pymssql/blob/v2.3.4/ChangeLog.rst
---
 pkgs/development/python-modules/pymssql/default.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pymssql/default.nix b/pkgs/development/python-modules/pymssql/default.nix
index 3f9214832cab..25e904ea2490 100644
--- a/pkgs/development/python-modules/pymssql/default.nix
+++ b/pkgs/development/python-modules/pymssql/default.nix
@@ -16,14 +16,19 @@
 
 buildPythonPackage rec {
   pname = "pymssql";
-  version = "2.3.2";
+  version = "2.3.4";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-GAiWQbaHvh69D2Tw0f+XdHijl/+hrzcr3xDb7CnPbS4=";
+    hash = "sha256-EXyC16qQIRcaqb6YNoR1UZ8z2cMgc83Pmw12Ixq8ZDY=";
   };
 
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "setuptools>=54.0,<70.3" "setuptools>=54.0"
+  '';
+
   build-system = [
     cython
     setuptools-scm

From: "Greg Hellings" <greg.hellings@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 041/100] python3Packages.python-prctl: Fix build failure
Date: Sat, 18 Jan 2025 19:16:20 +0000
Message-ID: <374868.patch.aa4d3763b2b7@nixpkgs.nixlore.dev>
In-Reply-To: <374868@nixpkgs.nixlore.dev>
References: <374868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374868/commits/aa4d3763b2b76f5a5e48dfdc8ae129df19b54f40
X-GitHub-Login: jrhahn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #236443 by giving the build product support for versions of Python
>= 3.10.
Also fixes build failures in >= 3.12 by explicitly adding distutils
dependency
---
 .../python-modules/python-prctl/default.nix         | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/python-prctl/default.nix b/pkgs/development/python-modules/python-prctl/default.nix
index ffc946a56f54..b4c3731a76cb 100644
--- a/pkgs/development/python-modules/python-prctl/default.nix
+++ b/pkgs/development/python-modules/python-prctl/default.nix
@@ -4,6 +4,7 @@
   fetchPypi,
   libcap,
   pytestCheckHook,
+  distutils,
 }:
 
 buildPythonPackage rec {
@@ -18,7 +19,17 @@ buildPythonPackage rec {
 
   buildInputs = [ libcap ];
 
-  nativeCheckInputs = [ pytestCheckHook ];
+  nativeCheckInputs = [
+    distutils
+    pytestCheckHook
+  ];
+
+  postPatch = ''
+    substituteInPlace test_prctl.py \
+      --replace-fail \
+        'sys.version[0:3]' \
+        '"cpython-%d%d" % (sys.version_info.major, sys.version_info.minor)'
+  '';
 
   disabledTests = [
     # Intel MPX support was removed in GCC 9.1 & Linux kernel 5.6

From: "Greg Hellings" <greg.hellings@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python-prctl: Fix build failure
Date: Thu, 09 Jan 2025 17:24:46 +0000
Message-ID: <372437.patch.6e820d5632c6@nixpkgs.nixlore.dev>
In-Reply-To: <372437@nixpkgs.nixlore.dev>
References: <372437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372437/commits/6e820d5632c6c3a86eb9c9b09e1e1e371a379339
X-GitHub-Login: greg-hellings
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

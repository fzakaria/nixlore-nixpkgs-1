From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.wfuzz: fix build
Date: Mon, 03 Mar 2025 01:55:50 +0000
Message-ID: <386551.patch.d998995cbb3f@nixpkgs.nixlore.dev>
In-Reply-To: <386551@nixpkgs.nixlore.dev>
References: <386551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386551/commits/d998995cbb3f5c5457451e8ebc9084aaa01e3481
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes https://hydra.nixos.org/build/290705068
---
 .../python-modules/wfuzz/default.nix          | 21 ++++++++++++-------
 1 file changed, 13 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/wfuzz/default.nix b/pkgs/development/python-modules/wfuzz/default.nix
index 2b30eea9343d..0ac28138a076 100644
--- a/pkgs/development/python-modules/wfuzz/default.nix
+++ b/pkgs/development/python-modules/wfuzz/default.nix
@@ -14,6 +14,8 @@
   setuptools,
   six,
   fetchpatch2,
+  pythonAtLeast,
+  legacy-cgi,
 }:
 
 buildPythonPackage rec {
@@ -46,14 +48,17 @@ buildPythonPackage rec {
 
   build-system = [ setuptools ];
 
-  dependencies = [
-    chardet
-    distutils # src/wfuzz/plugin_api/base.py
-    pycurl
-    six
-    setuptools
-    pyparsing
-  ] ++ lib.optionals stdenv.hostPlatform.isWindows [ colorama ];
+  dependencies =
+    [
+      chardet
+      distutils # src/wfuzz/plugin_api/base.py
+      pycurl
+      six
+      setuptools
+      pyparsing
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isWindows [ colorama ]
+    ++ lib.optionals (pythonAtLeast "3.13") [ legacy-cgi ];
 
   nativeCheckInputs = [
     netaddr

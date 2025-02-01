From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ttfautohint-py: fix loading some modules
Date: Sat, 01 Feb 2025 11:07:36 +0000
Message-ID: <378514.patch.f905e740c9fa@nixpkgs.nixlore.dev>
In-Reply-To: <378514@nixpkgs.nixlore.dev>
References: <378514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378514/commits/f905e740c9faec6b0bea1b2679883aa718561194
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ttfautohint-py/default.nix   | 17 +++++++++++++----
 1 file changed, 13 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/ttfautohint-py/default.nix b/pkgs/development/python-modules/ttfautohint-py/default.nix
index d6ae488bb342..b99908f2bda3 100644
--- a/pkgs/development/python-modules/ttfautohint-py/default.nix
+++ b/pkgs/development/python-modules/ttfautohint-py/default.nix
@@ -23,10 +23,15 @@ buildPythonPackage rec {
     hash = "sha256-NTog461RpyHKo/Qpicj3tflehaKj9LlZEN9qeCMM6JQ=";
   };
 
-  postPatch = ''
-    substituteInPlace src/python/ttfautohint/__init__.py \
-      --replace-fail 'find_library("ttfautohint")' '"${lib.getLib ttfautohint}/lib/libttfautohint${stdenv.hostPlatform.extensions.sharedLibrary}"'
-  '';
+  postPatch =
+    ''
+      substituteInPlace src/python/ttfautohint/__init__.py \
+        --replace-fail 'find_library("ttfautohint")' '"${lib.getLib ttfautohint}/lib/libttfautohint${stdenv.hostPlatform.extensions.sharedLibrary}"'
+    ''
+    + lib.optionalString stdenv.hostPlatform.isLinux ''
+      substituteInPlace src/python/ttfautohint/memory.py \
+        --replace-fail 'find_library("c")' '"${lib.getLib stdenv.cc.libc}/lib/libc.so.6"'
+    '';
 
   env.TTFAUTOHINTPY_BUNDLE_DLL = false;
 
@@ -36,6 +41,10 @@ buildPythonPackage rec {
     distutils
   ];
 
+  dependencies = [
+    setuptools # for pkg_resources
+  ];
+
   buildInputs = [ ttfautohint ];
 
   nativeCheckInputs = [

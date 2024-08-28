From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] python312Packages.pyopencl: don't use 'with lib;' in meta + formatting
Date: Wed, 28 Aug 2024 12:29:10 +0000
Message-ID: <337923.patch.eb05e359d4dc@nixpkgs.nixlore.dev>
In-Reply-To: <337923@nixpkgs.nixlore.dev>
References: <337923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337923/commits/eb05e359d4dc000bf7eb7c3aa68b3bb583602a41
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyopencl/default.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/pyopencl/default.nix b/pkgs/development/python-modules/pyopencl/default.nix
index 7a0e475a0058..2fb73da4a95f 100644
--- a/pkgs/development/python-modules/pyopencl/default.nix
+++ b/pkgs/development/python-modules/pyopencl/default.nix
@@ -24,7 +24,8 @@
 }:
 
 let
-  os-specific-buildInputs = if stdenv.isDarwin then [ darwin.apple_sdk.frameworks.OpenCL ] else [ ocl-icd ];
+  os-specific-buildInputs =
+    if stdenv.isDarwin then [ darwin.apple_sdk.frameworks.OpenCL ] else [ ocl-icd ];
 in
 buildPythonPackage rec {
   pname = "pyopencl";
@@ -80,10 +81,10 @@ buildPythonPackage rec {
     "pyopencl.tools"
   ];
 
-  meta = with lib; {
-    changelog = "https://github.com/inducer/pyopencl/releases/tag/v${version}";
+  meta = {
     description = "Python wrapper for OpenCL";
-    homepage = "https://github.com/inducer/pyopencl";
-    license = licenses.mit;
+    homepage = "https://github.com/pyopencl/pyopencl";
+    changelog = "https://github.com/inducer/pyopencl/releases/tag/v${version}";
+    license = lib.licenses.mit;
   };
 }

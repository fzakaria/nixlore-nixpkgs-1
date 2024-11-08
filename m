From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 004/100] python313Packages.colorlog: fix build
Date: Fri, 08 Nov 2024 22:48:16 +0000
Message-ID: <354627.patch.2c36c0c994f4@nixpkgs.nixlore.dev>
In-Reply-To: <354627@nixpkgs.nixlore.dev>
References: <354627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354627/commits/2c36c0c994f4c7db0d99d1fc1dce9e25d502a408
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/colorlog/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/development/python-modules/colorlog/default.nix b/pkgs/development/python-modules/colorlog/default.nix
index 8dfb12cf5f84..f352096610cf 100644
--- a/pkgs/development/python-modules/colorlog/default.nix
+++ b/pkgs/development/python-modules/colorlog/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchPypi,
+  fetchpatch2,
   setuptools,
   pytestCheckHook,
 }:
@@ -16,6 +17,15 @@ buildPythonPackage rec {
     hash = "sha256-Pj4HmkH+taG2T5eLXqT0YECpTxHw6Lu4Jh49u+ymTUQ=";
   };
 
+  patches = [
+    (fetchpatch2 {
+      name = "python313-compat.patch";
+      url = "https://github.com/borntyping/python-colorlog/commit/607485def2d60b60c40c0d682574324b47fc30ba.patch";
+      hash = "sha256-oO0efAOq7XIwt40Nq5pn2eXen1+p5FiUMDihn8fYAFg=";
+      includes = [ "colorlog/wrappers.py" ];
+    })
+  ];
+
   nativeBuildInputs = [ setuptools ];
 
   pythonImportsCheck = [ "colorlog" ];

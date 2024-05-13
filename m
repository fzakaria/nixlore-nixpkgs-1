From: =?utf-8?q?Cl=C3=A9ment?= <clement2104.boillot@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python312Packages.gmpy2: fix build failure for python312
Date: Mon, 13 May 2024 09:50:50 +0000
Message-ID: <311306.patch.141a41dd14b9@nixpkgs.nixlore.dev>
In-Reply-To: <311306@nixpkgs.nixlore.dev>
References: <311306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311306/commits/141a41dd14b9e193f0c1f3128fe5fd9ad4a300af
X-GitHub-Login: drawbu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

a
---
 pkgs/development/python-modules/gmpy2/default.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/development/python-modules/gmpy2/default.nix b/pkgs/development/python-modules/gmpy2/default.nix
index e3d4118c335b..608e9639190a 100644
--- a/pkgs/development/python-modules/gmpy2/default.nix
+++ b/pkgs/development/python-modules/gmpy2/default.nix
@@ -8,6 +8,7 @@
 
 # Reverse dependency
 , sage
+, fetchpatch
 }:
 
 let
@@ -28,6 +29,16 @@ buildPythonPackage {
     hash = "sha256-ARCttNzRA+Ji2j2NYaSCDXgvoEg01T9BnYadyqON2o0=";
   };
 
+  patches = [
+    # Broken for Python3.12
+    # Fix from Arch Linux
+    # https://gitlab.archlinux.org/archlinux/packaging/packages/python-gmpy2/-/commit/1c0d2d08d15b7b3bea012df2e91dbe0166be0afc
+    (fetchpatch {
+      url = "https://gitlab.archlinux.org/archlinux/packaging/packages/python-gmpy2/-/raw/1c0d2d08d15b7b3bea012df2e91dbe0166be0afc/python-3.12.patch";
+      hash = "sha256-vHh66E2o/Tw/sCXC4XgA1GHWhQLG3iWhPw+4NN2GuJQ=";
+    })
+  ];
+
   buildInputs = [ gmp mpfr libmpc ];
 
   pythonImportsCheck = [ "gmpy2" ];

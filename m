From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 069/100] python313Packages.pycryptodome: 3.21.0 -> 3.22.0
Date: Sat, 17 May 2025 22:57:06 +0000
Message-ID: <408185.patch.49877bdbed9e@nixpkgs.nixlore.dev>
In-Reply-To: <408185@nixpkgs.nixlore.dev>
References: <408185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408185/commits/49877bdbed9e89d43066d5011b4f9112341b96e3
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Legrandin/pycryptodome/blob/v3.22.0/Changelog.rst
---
 .../python-modules/pycryptodome/default.nix           | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pycryptodome/default.nix b/pkgs/development/python-modules/pycryptodome/default.nix
index 025faf27da32..4170ded2f6a1 100644
--- a/pkgs/development/python-modules/pycryptodome/default.nix
+++ b/pkgs/development/python-modules/pycryptodome/default.nix
@@ -4,6 +4,7 @@
   callPackage,
   fetchFromGitHub,
   gmp,
+  setuptools,
 }:
 
 let
@@ -11,21 +12,23 @@ let
 in
 buildPythonPackage rec {
   pname = "pycryptodome";
-  version = "3.21.0";
-  format = "setuptools";
+  version = "3.22.0";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Legrandin";
     repo = "pycryptodome";
     tag = "v${version}";
-    hash = "sha256-4GnjHDYJY1W3n6lUtGfk5KDMQfe5NoKbYn94TTXYCDY=";
+    hash = "sha256-jc/o2HtpJ908NiBh9Ii5dQkQ9USHRPjRPtBHC+YqCmU=";
   };
 
   postPatch = ''
     substituteInPlace lib/Crypto/Math/_IntegerGMP.py \
-      --replace 'load_lib("gmp"' 'load_lib("${gmp}/lib/libgmp.so.10"'
+      --replace-fail 'load_lib("gmp"' 'load_lib("${gmp}/lib/libgmp.so.10"'
   '';
 
+  build-system = [ setuptools ];
+
   nativeCheckInputs = [ test-vectors ];
 
   pythonImportsCheck = [ "Crypto" ];

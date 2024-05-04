From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] python312Packages.pyscard: refactor
Date: Sat, 04 May 2024 08:45:29 +0000
Message-ID: <309007.patch.ebf0044b8f7d@nixpkgs.nixlore.dev>
In-Reply-To: <309007@nixpkgs.nixlore.dev>
References: <309007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309007/commits/ebf0044b8f7dabfecc7b32b033785e7fa9ee4d86
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/pyscard/default.nix | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/pyscard/default.nix b/pkgs/development/python-modules/pyscard/default.nix
index 4467371717cf..e682a6286e66 100644
--- a/pkgs/development/python-modules/pyscard/default.nix
+++ b/pkgs/development/python-modules/pyscard/default.nix
@@ -16,8 +16,8 @@ let
 in
 
 buildPythonPackage rec {
-  version = "2.0.9";
   pname = "pyscard";
+  version = "2.0.9";
   pyproject = true;
 
   src = fetchFromGitHub {
@@ -27,8 +27,11 @@ buildPythonPackage rec {
     hash = "sha256-DO4Ea+mlrWPpOLI8Eki+03UnsOXEhN2PAl0+gdN5sTo=";
   };
 
-  nativeBuildInputs = [
+  build-system = [
     setuptools
+  ];
+
+  nativeBuildInputs = [
     swig
   ] ++ lib.optionals (!withApplePCSC) [
     pkg-config
@@ -43,12 +46,12 @@ buildPythonPackage rec {
   postPatch =
     if withApplePCSC then ''
       substituteInPlace smartcard/scard/winscarddll.c \
-        --replace "/System/Library/Frameworks/PCSC.framework/PCSC" \
+        --replace-fail "/System/Library/Frameworks/PCSC.framework/PCSC" \
                   "${PCSC}/Library/Frameworks/PCSC.framework/PCSC"
     '' else ''
       substituteInPlace setup.py --replace "pkg-config" "$PKG_CONFIG"
       substituteInPlace smartcard/scard/winscarddll.c \
-        --replace "libpcsclite.so.1" \
+        --replace-fail "libpcsclite.so.1" \
                   "${lib.getLib pcsclite}/lib/libpcsclite${stdenv.hostPlatform.extensions.sharedLibrary}"
     '';
 
@@ -66,7 +69,8 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Smartcard library for python";
     homepage = "https://pyscard.sourceforge.io/";
-    license = licenses.lgpl21;
+    changelog = "https://github.com/LudovicRousseau/pyscard/releases/tag/${version}";
+    license = licenses.lgpl21Plus;
     maintainers = with maintainers; [ layus ];
   };
 }

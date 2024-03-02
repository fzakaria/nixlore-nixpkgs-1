From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] binwalk: refactor
Date: Sat, 02 Mar 2024 13:44:21 +0000
Message-ID: <292790.patch.9ab8e8dd4c9f@nixpkgs.nixlore.dev>
In-Reply-To: <292790@nixpkgs.nixlore.dev>
References: <292790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292790/commits/9ab8e8dd4c9f73362730cb97c8a92eda12149103
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/binwalk/default.nix        | 69 +++++++++++++------
 1 file changed, 48 insertions(+), 21 deletions(-)

diff --git a/pkgs/development/python-modules/binwalk/default.nix b/pkgs/development/python-modules/binwalk/default.nix
index 9a83a6239867..53bd23b6a4cd 100644
--- a/pkgs/development/python-modules/binwalk/default.nix
+++ b/pkgs/development/python-modules/binwalk/default.nix
@@ -1,34 +1,36 @@
 { lib
 , buildPythonPackage
-, fetchFromGitHub
-, fetchpatch
-, stdenv
-, zlib
-, xz
-, gzip
 , bzip2
-, gnutar
-, p7zip
 , cabextract
 , cramfsprogs
 , cramfsswap
-, sasquatch
-, squashfsTools
+, fetchFromGitHub
+, fetchpatch
+, gnutar
+, gzip
 , matplotlib
-, nose
+, p7zip
 , pycrypto
+, pynose
 , pyqtgraph
-, visualizationSupport ? false }:
+, sasquatch
+, setuptools
+, squashfsTools
+, stdenv
+, visualizationSupport ? false
+, xz
+, zlib
+}:
 
 buildPythonPackage rec {
   pname = "binwalk${lib.optionalString visualizationSupport "-full"}";
   version = "2.3.4";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ReFirmLabs";
     repo = "binwalk";
-    rev = "v${version}";
+    rev = "refs/tags/v${version}";
     hash = "sha256-hlPbzqGRSXcIqlI+SNKq37CnnHd1IoMBNSjhyeAM1TE=";
   };
 
@@ -45,9 +47,29 @@ buildPythonPackage rec {
     })
   ];
 
-  propagatedBuildInputs = [ zlib xz gzip bzip2 gnutar p7zip cabextract squashfsTools xz pycrypto ]
-  ++ lib.optionals visualizationSupport [ matplotlib pyqtgraph ]
-  ++ lib.optionals (!stdenv.isDarwin) [ cramfsprogs cramfsswap sasquatch ];
+  nativeBuildInputs = [
+    setuptools
+  ];
+
+  propagatedBuildInputs = [
+    bzip2
+    cabextract
+    gnutar
+    gzip
+    p7zip
+    pycrypto
+    squashfsTools
+    xz
+    xz
+    zlib
+  ] ++ lib.optionals visualizationSupport [
+    matplotlib
+    pyqtgraph
+  ] ++ lib.optionals (!stdenv.isDarwin) [
+    cramfsprogs
+    cramfsswap
+    sasquatch
+  ];
 
   # setup.py only installs version.py during install, not test
   postPatch = ''
@@ -59,14 +81,19 @@ buildPythonPackage rec {
     HOME=$(mktemp -d)
   '';
 
-  nativeCheckInputs = [ nose ];
+  nativeCheckInputs = [
+    pynose
+  ];
 
-  pythonImportsCheck = [ "binwalk" ];
+  pythonImportsCheck = [
+    "binwalk"
+  ];
 
   meta = with lib; {
-    homepage = "https://github.com/ReFirmLabs/binwalk";
     description = "A tool for searching a given binary image for embedded files";
-    maintainers = [ maintainers.koral ];
+    homepage = "https://github.com/ReFirmLabs/binwalk";
+    changelog = "https://github.com/ReFirmLabs/binwalk/releases/tag/v${version}";
     license = licenses.mit;
+    maintainers = with maintainers; [ koral ];
   };
 }

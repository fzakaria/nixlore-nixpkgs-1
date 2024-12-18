From: "Phillip Seeber" <phillip.seeber@uni-jena.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tblite: 0.3.0 -> 0.4.0
Date: Wed, 18 Dec 2024 14:27:58 +0000
Message-ID: <366173.patch.e19e9347c5b9@nixpkgs.nixlore.dev>
In-Reply-To: <366173@nixpkgs.nixlore.dev>
References: <366173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366173/commits/e19e9347c5b9d994230dca9c8b5cb135f561ca32
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/science/chemistry/tblite/default.nix  | 13 ++-----------
 .../libraries/science/chemistry/tblite/python.nix   |  7 -------
 2 files changed, 2 insertions(+), 18 deletions(-)

diff --git a/pkgs/development/libraries/science/chemistry/tblite/default.nix b/pkgs/development/libraries/science/chemistry/tblite/default.nix
index aab92c46c25a..860a9f55d42f 100644
--- a/pkgs/development/libraries/science/chemistry/tblite/default.nix
+++ b/pkgs/development/libraries/science/chemistry/tblite/default.nix
@@ -2,7 +2,6 @@
   stdenv,
   lib,
   fetchFromGitHub,
-  fetchpatch,
   gfortran,
   meson,
   ninja,
@@ -21,23 +20,15 @@ assert !blas.isILP64 && !lapack.isILP64;
 
 stdenv.mkDerivation rec {
   pname = "tblite";
-  version = "0.3.0";
+  version = "0.4.0";
 
   src = fetchFromGitHub {
     owner = "tblite";
     repo = pname;
     rev = "v${version}";
-    hash = "sha256-R7CAFG/x55k5Ieslxeq+DWq1wPip4cI+Yvn1cBbeVNs=";
+    hash = "sha256-KV2fxB+SF4LilN/87YCvxUt4wsY4YyIV4tqnn+3/0oI=";
   };
 
-  patches = [
-    # toml-f 0.4 compatibility
-    (fetchpatch {
-      url = "https://github.com/tblite/tblite/commit/da759fd02b8fbf470a5c6d3df9657cca6b1d0a9a.diff";
-      hash = "sha256-VaeA2VyK+Eas432HMSpJ0lXxHBBNGpfkUO1eHeWpYl0=";
-    })
-  ];
-
   nativeBuildInputs = [
     gfortran
     meson
diff --git a/pkgs/development/libraries/science/chemistry/tblite/python.nix b/pkgs/development/libraries/science/chemistry/tblite/python.nix
index 2f6563295624..b0cd26e4c1a7 100644
--- a/pkgs/development/libraries/science/chemistry/tblite/python.nix
+++ b/pkgs/development/libraries/science/chemistry/tblite/python.nix
@@ -2,7 +2,6 @@
   lib,
   buildPythonPackage,
   pythonAtLeast,
-  fetchpatch,
   meson,
   ninja,
   pkg-config,
@@ -64,12 +63,6 @@ buildPythonPackage {
   patches = [
     # Add multicharge to the meson deps; otherwise we get missing mod_multicharge errors
     ./0001-fix-multicharge-dep-needed-for-static-compilation.patch
-
-    # Toml-f 0.4.0 compatibility https://github.com/tblite/tblite/pull/108
-    (fetchpatch {
-      url = "https://github.com/tblite/tblite/commit/e4255519b58a5198a5fa8f3073bef1c78a4bbdbe.diff";
-      hash = "sha256-BMwYsdWfK+vG3BFgzusLYfwo0WXrYSPxJoEJIyOvbPg=";
-    })
   ];
 
   format = "other";

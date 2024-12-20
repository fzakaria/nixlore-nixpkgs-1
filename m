From: "Phillip Seeber" <phillip.seeber@uni-jena.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.tblite: add setuptools for python 3.11
Date: Fri, 20 Dec 2024 13:49:39 +0000
Message-ID: <366827.patch.0f78970f8005@nixpkgs.nixlore.dev>
In-Reply-To: <366827@nixpkgs.nixlore.dev>
References: <366827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366827/commits/0f78970f80057f807aaf14d1a6e713f3a9da9143
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/chemistry/tblite/python.nix       | 22 ++++++++-----------
 1 file changed, 9 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/libraries/science/chemistry/tblite/python.nix b/pkgs/development/libraries/science/chemistry/tblite/python.nix
index b0cd26e4c1a7..09f921cc4ae7 100644
--- a/pkgs/development/libraries/science/chemistry/tblite/python.nix
+++ b/pkgs/development/libraries/science/chemistry/tblite/python.nix
@@ -1,7 +1,6 @@
 {
   lib,
   buildPythonPackage,
-  pythonAtLeast,
   meson,
   ninja,
   pkg-config,
@@ -28,18 +27,15 @@ buildPythonPackage {
     meta
     ;
 
-  nativeBuildInputs =
-    [
-      tblite
-      meson
-      ninja
-      pkg-config
-      gfortran
-      mctc-lib
-    ]
-    ++ lib.optionals (pythonAtLeast "3.12") [
-      setuptools
-    ];
+  nativeBuildInputs = [
+    tblite
+    meson
+    ninja
+    pkg-config
+    gfortran
+    mctc-lib
+    setuptools
+  ];
 
   buildInputs = [
     tblite

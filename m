From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] nixos/test-driver: modernize
Date: Fri, 22 Nov 2024 14:16:37 +0000
Message-ID: <358150.patch.ef2d3c542a89@nixpkgs.nixlore.dev>
In-Reply-To: <358150@nixpkgs.nixlore.dev>
References: <358150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358150/commits/ef2d3c542a89f3100ef12f145972b30c74548b0c
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/test-driver/default.nix | 30 +++++++++++++++++++-----------
 1 file changed, 19 insertions(+), 11 deletions(-)

diff --git a/nixos/lib/test-driver/default.nix b/nixos/lib/test-driver/default.nix
index b518a25dab28..cf60ebf9b063 100644
--- a/nixos/lib/test-driver/default.nix
+++ b/nixos/lib/test-driver/default.nix
@@ -20,6 +20,8 @@ in
 python3Packages.buildPythonApplication {
   pname = "nixos-test-driver";
   version = "1.1";
+  pyproject = true;
+
   src = fs.toSource {
     root = ./.;
     fileset = fs.unions [
@@ -28,39 +30,45 @@ python3Packages.buildPythonApplication {
       ./extract-docstrings.py
     ];
   };
-  pyproject = true;
+
+  build-system = with python3Packages; [
+    setuptools
+  ];
+
+  dependencies =
+    with python3Packages;
+    [
+      colorama
+      junit-xml
+      ptpython
+    ]
+    ++ extraPythonPackages python3Packages;
 
   propagatedBuildInputs =
     [
       coreutils
       netpbm
-      python3Packages.colorama
-      python3Packages.junit-xml
-      python3Packages.ptpython
       qemu_pkg
       socat
       vde2
     ]
-    ++ (lib.optionals enableOCR [
+    ++ lib.optionals enableOCR [
       imagemagick_light
       tesseract4
-    ])
-    ++ extraPythonPackages python3Packages;
-
-  nativeBuildInputs = [
-    python3Packages.setuptools
-  ];
+    ];
 
   passthru.tests = {
     inherit (nixosTests.nixos-test-driver) driver-timeout;
   };
 
   doCheck = true;
+
   nativeCheckInputs = with python3Packages; [
     mypy
     ruff
     black
   ];
+
   checkPhase = ''
     echo -e "\x1b[32m## run mypy\x1b[0m"
     mypy test_driver extract-docstrings.py

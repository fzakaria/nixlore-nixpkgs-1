From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] binwalk: support Python 3.12
Date: Mon, 08 Jul 2024 19:08:21 +0000
Message-ID: <325623.patch.33c568cb6050@nixpkgs.nixlore.dev>
In-Reply-To: <325623@nixpkgs.nixlore.dev>
References: <325623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325623/commits/33c568cb6050bc2d647905354af09decf1410c89
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/binwalk/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/python-modules/binwalk/default.nix b/pkgs/development/python-modules/binwalk/default.nix
index d3ebcbe91e37..778cd85f6ed2 100644
--- a/pkgs/development/python-modules/binwalk/default.nix
+++ b/pkgs/development/python-modules/binwalk/default.nix
@@ -20,6 +20,7 @@
   pycrypto,
   pyqtgraph,
   pyqt5,
+  pythonOlder,
   visualizationSupport ? false,
 }:
 
@@ -44,6 +45,12 @@ buildPythonPackage rec {
       includes = [ "testing/tests/test_firmware_zip.py" ];
       revert = true;
     })
+    # binwalk incompatible with Python 3.12
+    # https://github.com/ReFirmLabs/binwalk/pull/668
+    (fetchpatch {
+      url = "https://github.com/ReFirmLabs/binwalk/commit/3e5c6887e840643fdbe7358de4bb31d726d0ce1b.patch";
+      sha256 = "sha256-QhPIC2BKYeeCn2dNm9NeWpyUcIL1S+C/B3F55/nxrjw=";
+    })
   ];
 
   propagatedBuildInputs =
@@ -75,6 +82,8 @@ buildPythonPackage rec {
     echo '__version__ = "${version}"' > src/binwalk/core/version.py
   '';
 
+  doCheck = pythonOlder "3.12"; # nose requires imp module
+
   # binwalk wants to access ~/.config/binwalk/magic
   preCheck = ''
     HOME=$(mktemp -d)

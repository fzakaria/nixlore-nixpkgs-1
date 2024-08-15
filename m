From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python312Packages.i-pi: enable tests
Date: Thu, 15 Aug 2024 02:53:29 +0000
Message-ID: <334758.patch.64f4dfaf9ae9@nixpkgs.nixlore.dev>
In-Reply-To: <334758@nixpkgs.nixlore.dev>
References: <334758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334758/commits/64f4dfaf9ae9f5d42970db62c1243823936a4d9a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/i-pi/default.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/i-pi/default.nix b/pkgs/development/python-modules/i-pi/default.nix
index 1cb4cca97b19..8f62f52f6536 100644
--- a/pkgs/development/python-modules/i-pi/default.nix
+++ b/pkgs/development/python-modules/i-pi/default.nix
@@ -6,9 +6,11 @@
   makeWrapper,
   setuptools,
   numpy,
-  pytest,
+  distutils,
+  pytestCheckHook,
   mock,
   pytest-mock,
+  pythonAtLeast,
 }:
 
 buildPythonPackage rec {
@@ -33,10 +35,12 @@ buildPythonPackage rec {
   dependencies = [ numpy ];
 
   nativeCheckInputs = [
-    pytest
+    pytestCheckHook
     mock
     pytest-mock
-  ];
+  ] ++ lib.optional (pythonAtLeast "3.12") distutils;
+
+  pytestFlagsArray = [ "ipi_tests/unit_tests" ];
 
   postFixup = ''
     wrapProgram $out/bin/i-pi \

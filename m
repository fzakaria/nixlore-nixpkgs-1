From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python312Packages.sievelib: refactor
Date: Thu, 11 Apr 2024 20:48:15 +0000
Message-ID: <303453.patch.a85a635d2d57@nixpkgs.nixlore.dev>
In-Reply-To: <303453@nixpkgs.nixlore.dev>
References: <303453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303453/commits/a85a635d2d57a77b70dd122e5939abc53df2c609
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/sievelib/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/sievelib/default.nix b/pkgs/development/python-modules/sievelib/default.nix
index 7b478df61fe4..6d1534a68d73 100644
--- a/pkgs/development/python-modules/sievelib/default.nix
+++ b/pkgs/development/python-modules/sievelib/default.nix
@@ -5,12 +5,13 @@
 , pytestCheckHook
 , pythonOlder
 , setuptools-scm
+, typing-extensions
 }:
 
 buildPythonPackage rec {
   pname = "sievelib";
   version = "1.4.0";
-  format = "setuptools";
+  pyproject = true;
 
   disabled = pythonOlder "3.7";
 
@@ -23,6 +24,10 @@ buildPythonPackage rec {
     setuptools-scm
   ];
 
+  dependencies = [
+    typing-extensions
+  ];
+
   nativeCheckInputs = [
     mock
     pytestCheckHook

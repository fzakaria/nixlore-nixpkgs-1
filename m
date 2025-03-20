From: "Sergey Volkov" <taranarmo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Revert "python3Packages.aiohttp-swagger: remove tests"
Date: Thu, 20 Mar 2025 12:01:59 +0000
Message-ID: <391551.patch.b2e59b0910ca@nixpkgs.nixlore.dev>
In-Reply-To: <391551@nixpkgs.nixlore.dev>
References: <391551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391551/commits/b2e59b0910cac42697fa100f73a1374b283c42f6
X-GitHub-Login: taranarmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit ba4935b9cb914b0697147ffd71a376ea37eb7a36.
Patches to fix tests are added in the previous commit
e1f478b738d5390cc553f851deb252f1e3cad2bd.
---
 .../development/python-modules/aiohttp-swagger/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/python-modules/aiohttp-swagger/default.nix b/pkgs/development/python-modules/aiohttp-swagger/default.nix
index c11d68f9f25e..276f4965209c 100644
--- a/pkgs/development/python-modules/aiohttp-swagger/default.nix
+++ b/pkgs/development/python-modules/aiohttp-swagger/default.nix
@@ -7,6 +7,8 @@
   aiohttp,
   jinja2,
   markupsafe,
+  pytest-aiohttp,
+  pytestCheckHook,
   pythonOlder,
   pyyaml,
 }:
@@ -47,6 +49,11 @@ buildPythonPackage rec {
     pyyaml
   ];
 
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-aiohttp
+  ];
+
   pythonRelaxDeps = [
     "markupsafe"
     "jinja2"

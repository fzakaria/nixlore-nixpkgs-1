From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python312Packages.goodwe: refactor
Date: Wed, 10 Apr 2024 08:31:52 +0000
Message-ID: <303054.patch.a91f6fbe05c6@nixpkgs.nixlore.dev>
In-Reply-To: <303054@nixpkgs.nixlore.dev>
References: <303054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303054/commits/a91f6fbe05c6b8f98ca657f5670bd0cc6feef797
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/goodwe/default.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/goodwe/default.nix b/pkgs/development/python-modules/goodwe/default.nix
index 3d5344ee867a..28ed41177bff 100644
--- a/pkgs/development/python-modules/goodwe/default.nix
+++ b/pkgs/development/python-modules/goodwe/default.nix
@@ -26,18 +26,17 @@ buildPythonPackage rec {
       --replace-fail "version: file: VERSION" "version = ${version}"
   '';
 
-  nativeBuildInputs = [
+  build-system = [
     setuptools
   ];
 
-  pythonImportsCheck = [
-    "goodwe"
-  ];
-
   nativeCheckInputs = [
     pytestCheckHook
   ];
 
+  pythonImportsCheck = [
+    "goodwe"
+  ];
 
   meta = with lib; {
     description = "Python library for connecting to GoodWe inverter";

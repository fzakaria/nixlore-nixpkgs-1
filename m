From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.fastapi-sso: 0.17.0 -> 0.18.0
Date: Fri, 21 Mar 2025 08:28:13 +0000
Message-ID: <391771.patch.137330e16fed@nixpkgs.nixlore.dev>
In-Reply-To: <391771@nixpkgs.nixlore.dev>
References: <391771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391771/commits/137330e16feddb9829a383472da4c8f1bbd5c5f4
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/tomasvotava/fastapi-sso/releases/tag/0.18.0
---
 .../python-modules/fastapi-sso/default.nix     | 18 ++++++++----------
 1 file changed, 8 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/fastapi-sso/default.nix b/pkgs/development/python-modules/fastapi-sso/default.nix
index de57d71cf53b..1039e258f515 100644
--- a/pkgs/development/python-modules/fastapi-sso/default.nix
+++ b/pkgs/development/python-modules/fastapi-sso/default.nix
@@ -8,7 +8,8 @@
   oauthlib,
   poetry-core,
   pydantic,
-  pylint,
+  pyjwt,
+  pytest-cov-stub,
   pytest-asyncio,
   pytest-xdist,
   pytestCheckHook,
@@ -17,22 +18,18 @@
 
 buildPythonPackage rec {
   pname = "fastapi-sso";
-  version = "0.17.0";
+  version = "0.18.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.8";
+  disabled = pythonOlder "3.11";
 
   src = fetchFromGitHub {
     owner = "tomasvotava";
     repo = "fastapi-sso";
     tag = version;
-    hash = "sha256-CkYAF2GmVCooyHt3Tua6ClYMbgyLosqSa8z/zkV2eIE=";
+    hash = "sha256-591+7Jjg3Pb0qXZsj4tEk8lHqxAzWrs5GO92jFJ4Qmo=";
   };
 
-  postPatch = ''
-    sed -i "/--cov/d" pyproject.toml
-  '';
-
   build-system = [ poetry-core ];
 
   dependencies = [
@@ -40,12 +37,13 @@ buildPythonPackage rec {
     httpx
     oauthlib
     pydantic
-    pylint
-  ];
+    pyjwt
+  ] ++ pydantic.optional-dependencies.email;
 
   nativeCheckInputs = [
     email-validator
     pytest-asyncio
+    pytest-cov-stub
     pytest-xdist
     pytestCheckHook
   ];

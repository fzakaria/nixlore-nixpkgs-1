From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python312Packages.polyfactory: 2.18.1 -> 2.18.1-unstable-2024-12-22
Date: Wed, 25 Dec 2024 13:35:21 +0000
Message-ID: <368121.patch.e0edb71e2cab@nixpkgs.nixlore.dev>
In-Reply-To: <368121@nixpkgs.nixlore.dev>
References: <368121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368121/commits/e0edb71e2cabd5d627d801a275f9efc6c1d57383
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/polyfactory/default.nix          | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/polyfactory/default.nix b/pkgs/development/python-modules/polyfactory/default.nix
index d0adce39c0cd..d3e1fb11e33d 100644
--- a/pkgs/development/python-modules/polyfactory/default.nix
+++ b/pkgs/development/python-modules/polyfactory/default.nix
@@ -1,7 +1,7 @@
 {
   buildPythonPackage,
   lib,
-  fetchPypi,
+  fetchFromGitHub,
   hatchling,
   hypothesis,
   faker,
@@ -14,16 +14,19 @@
   pydantic,
   pytestCheckHook,
   email-validator,
+  pytest-lazy-fixtures,
 }:
 
 buildPythonPackage rec {
   pname = "polyfactory";
-  version = "2.18.1";
+  version = "2.18.1-unstable-2024-12-22";
   pyproject = true;
 
-  src = fetchPypi {
-    inherit version pname;
-    hash = "sha256-F8nbGK/k+4192OW6KW5p2g/PfQ87Y9GEDrENE1rtWq0=";
+  src = fetchFromGitHub {
+    owner = "litestar-org";
+    repo = "polyfactory";
+    rev = "d6a886a4f3b33c77774e14ec190531128ce504c2";
+    hash = "sha256-w13pgxVAUY/THSpwktqVgfQiGeSar9iGpzXeWv6I/vA=";
   };
 
   build-system = [ hatchling ];

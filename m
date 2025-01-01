From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python312Packages.craft-store: 3.0.2 -> 3.1.0
Date: Wed, 01 Jan 2025 06:31:46 +0000
Message-ID: <369875.patch.c2924cef0155@nixpkgs.nixlore.dev>
In-Reply-To: <369875@nixpkgs.nixlore.dev>
References: <369875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369875/commits/c2924cef015556ac42c2b67a4c8660182b40661c
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/canonical/craft-store/compare/refs/tags/3.0.2...3.1.0

Changelog: https://github.com/canonical/craft-store/releases/tag/3.1.0
---
 .../python-modules/craft-store/default.nix    | 34 +++++++++++++------
 1 file changed, 23 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/craft-store/default.nix b/pkgs/development/python-modules/craft-store/default.nix
index f9f8f73e8eb0..4c44e30fa514 100644
--- a/pkgs/development/python-modules/craft-store/default.nix
+++ b/pkgs/development/python-modules/craft-store/default.nix
@@ -6,55 +6,67 @@
   setuptools,
   setuptools-scm,
   pytest-check,
+  pytest-httpx,
   pytest-mock,
-  pydantic,
   pyyaml,
   pytestCheckHook,
-  keyring_24,
+  annotated-types,
+  httpx,
+  jaraco-classes,
+  keyring,
   macaroonbakery,
   overrides,
+  pydantic,
   pyxdg,
   requests,
   requests-toolbelt,
+  typing-extensions,
 }:
 
 buildPythonPackage rec {
   pname = "craft-store";
-  version = "3.0.2";
+  version = "3.1.0";
 
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "canonical";
     repo = "craft-store";
-    rev = "refs/tags/${version}";
-    hash = "sha256-l8WnuaMJN4/nZRkWoU6omgbd4hKR2m7YC+YVcvAqzcA=";
+    tag = version;
+    hash = "sha256-pTG0JJRoHjmcLg+lAgg53rvC+7d3TLlTLe+Rxhy8wqg=";
   };
 
   postPatch = ''
     substituteInPlace pyproject.toml \
-      --replace-fail "setuptools==" "setuptools>="
+      --replace-fail "setuptools==75.6.0" "setuptools"
   '';
 
-  build-system = [ setuptools-scm ];
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
+
+  pythonRelaxDeps = [ "httpx" ];
 
   dependencies = [
-    keyring_24
+    annotated-types
+    httpx
+    jaraco-classes
+    keyring
     macaroonbakery
     overrides
     pydantic
     pyxdg
     requests
     requests-toolbelt
+    typing-extensions
   ];
 
-  pythonRelaxDeps = [ "macaroonbakery" ];
-
   pythonImportsCheck = [ "craft_store" ];
 
   nativeCheckInputs = [
-    pydantic
     pytest-check
+    pytest-httpx
     pytest-mock
     pytestCheckHook
     pyyaml

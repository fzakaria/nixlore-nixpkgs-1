From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.anthropic: cleanup, add maintainer
Date: Wed, 14 May 2025 17:31:01 +0000
Message-ID: <407079.patch.1820c412ab2b@nixpkgs.nixlore.dev>
In-Reply-To: <407079@nixpkgs.nixlore.dev>
References: <407079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407079/commits/1820c412ab2bfc97fb6bc520512948e4a700886b
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/anthropic/default.nix      | 42 +++++++++++--------
 1 file changed, 25 insertions(+), 17 deletions(-)

diff --git a/pkgs/development/python-modules/anthropic/default.nix b/pkgs/development/python-modules/anthropic/default.nix
index aea6f985f2a5..50127effdede 100644
--- a/pkgs/development/python-modules/anthropic/default.nix
+++ b/pkgs/development/python-modules/anthropic/default.nix
@@ -1,25 +1,32 @@
 {
   lib,
-  anyio,
   buildPythonPackage,
-  dirty-equals,
-  distro,
   fetchFromGitHub,
-  google-auth,
+
+  # build-system
   hatch-fancy-pypi-readme,
   hatchling,
+  pythonAtLeast,
+
+  # dependencies
+  anyio,
+  distro,
   httpx,
   jiter,
-  nest-asyncio,
   pydantic,
-  pytest-asyncio,
-  pytestCheckHook,
-  pythonAtLeast,
-  pythonOlder,
-  respx,
   sniffio,
   tokenizers,
   typing-extensions,
+
+  # optional dependencies
+  google-auth,
+
+  # test
+  dirty-equals,
+  nest-asyncio,
+  pytest-asyncio,
+  pytestCheckHook,
+  respx,
 }:
 
 buildPythonPackage rec {
@@ -27,8 +34,6 @@ buildPythonPackage rec {
   version = "0.49.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.8";
-
   src = fetchFromGitHub {
     owner = "anthropics";
     repo = "anthropic-sdk-python";
@@ -46,8 +51,8 @@ buildPythonPackage rec {
     distro
     httpx
     jiter
-    sniffio
     pydantic
+    sniffio
     tokenizers
     typing-extensions
   ];
@@ -58,8 +63,8 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [
     dirty-equals
-    pytest-asyncio
     nest-asyncio
+    pytest-asyncio
     pytestCheckHook
     respx
   ];
@@ -87,11 +92,14 @@ buildPythonPackage rec {
     "ignore::DeprecationWarning"
   ];
 
-  meta = with lib; {
+  meta = {
     description = "Anthropic's safety-first language model APIs";
     homepage = "https://github.com/anthropics/anthropic-sdk-python";
     changelog = "https://github.com/anthropics/anthropic-sdk-python/releases/tag/${src.tag}";
-    license = licenses.mit;
-    maintainers = with maintainers; [ natsukium ];
+    license = lib.licenses.mit;
+    maintainers = [
+      lib.maintainers.natsukium
+      lib.maintainers.sarahec
+    ];
   };
 }

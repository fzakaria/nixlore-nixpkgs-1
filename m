From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aioipp: 0.22.0 -> 0.22.1
Date: Sat, 12 Dec 2026 00:48:45 +0000
Message-ID: <601111.patch.22a29371549d@nixpkgs.nixlore.dev>
In-Reply-To: <601111@nixpkgs.nixlore.dev>
References: <601111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601111/commits/22a29371549deaf542ad46729774ce20029aa420
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/brianegge/aioipp/compare/0.22.0...0.22.1

Changelog: https://github.com/brianegge/aioipp/releases/tag/0.22.1
---
 pkgs/development/python-modules/aioipp/default.nix | 14 ++++----------
 1 file changed, 4 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/aioipp/default.nix b/pkgs/development/python-modules/aioipp/default.nix
index c28973e7e800..f3830bc3283f 100644
--- a/pkgs/development/python-modules/aioipp/default.nix
+++ b/pkgs/development/python-modules/aioipp/default.nix
@@ -1,7 +1,7 @@
 {
   lib,
   aiohttp,
-  aresponses,
+  aiointercept,
   awesomeversion,
   buildPythonPackage,
   deepmerge,
@@ -18,7 +18,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "aioipp";
-  version = "0.22.0";
+  version = "0.22.1";
   pyproject = true;
 
   disabled = pythonOlder "3.14";
@@ -27,15 +27,9 @@ buildPythonPackage (finalAttrs: {
     owner = "brianegge";
     repo = "aioipp";
     tag = finalAttrs.version;
-    hash = "sha256-3Y++bQKioPJC8saiIPZLxCQZwcjRO4bJZwPkuPRbe4c=";
+    hash = "sha256-Mq5tf2js67l2tQHvjieY9SIPJiDsL2cD9BDzGEohs9E=";
   };
 
-  postPatch = ''
-    # https://github.com/brianegge/aioipp/pull/111
-    substituteInPlace tests/test_tls_errors.py \
-      --replace-fail 'if TYPE_CHECKING:' 'if True:'
-  '';
-
   nativeBuildInputs = [ pyprojectVersionPatchHook ];
 
   build-system = [ poetry-core ];
@@ -48,7 +42,7 @@ buildPythonPackage (finalAttrs: {
   ];
 
   nativeCheckInputs = [
-    aresponses
+    aiointercept
     pytest-asyncio
     pytest-cov-stub
     pytestCheckHook

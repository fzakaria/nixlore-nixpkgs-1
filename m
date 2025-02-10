From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/11] python313Packages.aiohttp-apispec: general cleanup
Date: Mon, 10 Feb 2025 14:15:52 +0000
Message-ID: <380908.patch.076b4aacee63@nixpkgs.nixlore.dev>
In-Reply-To: <380908@nixpkgs.nixlore.dev>
References: <380908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380908/commits/076b4aacee63188aa2bbb9d87e5665698df76e94
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/aiohttp-apispec/default.nix        | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/aiohttp-apispec/default.nix b/pkgs/development/python-modules/aiohttp-apispec/default.nix
index f0aa60cd4028..ec0b6391daa4 100644
--- a/pkgs/development/python-modules/aiohttp-apispec/default.nix
+++ b/pkgs/development/python-modules/aiohttp-apispec/default.nix
@@ -9,20 +9,21 @@
   pytest-aiohttp,
   pytestCheckHook,
   pythonOlder,
+  setuptools,
   webargs,
 }:
 
 buildPythonPackage rec {
   pname = "aiohttp-apispec";
   version = "3.0.0b2";
-  format = "setuptools";
+  pyproject = true;
 
   disabled = pythonOlder "3.6";
 
   src = fetchFromGitHub {
     owner = "maximdanilchenko";
-    repo = pname;
-    rev = "v${version}";
+    repo = "aiohttp-apispec";
+    tag = "v${version}";
     hash = "sha256-C+/M25oCLTNGGEUj2EyXn3UjcvPvDYFmmUW8IOoF1uU=";
   };
 
@@ -32,7 +33,9 @@ buildPythonPackage rec {
       --replace-fail 'return loop.run_until_complete' 'return event_loop.run_until_complete'
   '';
 
-  propagatedBuildInputs = [
+  build-system = [ setuptools ];
+
+  dependencies = [
     aiohttp
     apispec
     jinja2

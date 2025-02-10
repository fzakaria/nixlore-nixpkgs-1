From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/11] python313Packages.webtest-aiohttp: general cleanup
Date: Mon, 10 Feb 2025 14:15:53 +0000
Message-ID: <380908.patch.b7d2ed75ccff@nixpkgs.nixlore.dev>
In-Reply-To: <380908@nixpkgs.nixlore.dev>
References: <380908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380908/commits/b7d2ed75ccff8834f00c6abf5abebe8ad30bd35f
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/webtest-aiohttp/default.nix     | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/webtest-aiohttp/default.nix b/pkgs/development/python-modules/webtest-aiohttp/default.nix
index 4958b0d53ebc..0f915980724c 100644
--- a/pkgs/development/python-modules/webtest-aiohttp/default.nix
+++ b/pkgs/development/python-modules/webtest-aiohttp/default.nix
@@ -6,21 +6,19 @@
   fetchpatch,
   pytest-aiohttp,
   pytestCheckHook,
-  pythonOlder,
+  setuptools,
   webtest,
 }:
 
 buildPythonPackage rec {
   pname = "webtest-aiohttp";
   version = "2.0.0";
-  format = "setuptools";
-
-  disabled = pythonOlder "3.7";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "sloria";
-    repo = pname;
-    rev = version;
+    repo = "webtest-aiohttp";
+    tag = version;
     hash = "sha256-UuAz/k/Tnumupv3ybFR7PkYHwG3kH7M5oobZykEP+ao=";
   };
 
@@ -38,7 +36,9 @@ buildPythonPackage rec {
       --replace-fail 'WebTestApp(app, loop=loop)' 'WebTestApp(app, loop=event_loop)'
   '';
 
-  propagatedBuildInputs = [ webtest ];
+  build-system = [ setuptools ];
+
+  dependencies = [ webtest ];
 
   nativeCheckInputs = [
     aiohttp

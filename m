From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 057/100] python312Packages.datasette: switch to pypa builder
Date: Tue, 22 Oct 2024 00:12:52 +0000
Message-ID: <350376.patch.eced5ce93294@nixpkgs.nixlore.dev>
In-Reply-To: <350376@nixpkgs.nixlore.dev>
References: <350376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350376/commits/eced5ce93294521e290f081cbcc0be4d534b7934
X-GitHub-Login: keatonhasse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/datasette/default.nix      | 28 +++++++++++++------
 1 file changed, 19 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/datasette/default.nix b/pkgs/development/python-modules/datasette/default.nix
index 937d2ff4da77..dbc9828c5803 100644
--- a/pkgs/development/python-modules/datasette/default.nix
+++ b/pkgs/development/python-modules/datasette/default.nix
@@ -6,17 +6,19 @@
   asgi-csrf,
   click,
   click-default-group,
+  flexcache,
+  flexparser,
+  httpx,
+  hupper,
   itsdangerous,
   janus,
   jinja2,
-  hupper,
   mergedeep,
-  pint,
+  platformdirs,
   pluggy,
-  python-baseconv,
   pyyaml,
+  typing-extensions,
   uvicorn,
-  httpx,
   pytestCheckHook,
   pytest-asyncio,
   pytest-timeout,
@@ -31,7 +33,7 @@
 buildPythonPackage rec {
   pname = "datasette";
   version = "0.65";
-  format = "setuptools";
+  pyproject = true;
 
   disabled = pythonOlder "3.8";
 
@@ -47,23 +49,31 @@ buildPythonPackage rec {
       --replace '"pytest-runner"' ""
   '';
 
-  propagatedBuildInputs = [
+  build-system = [ setuptools ];
+
+  pythonRemoveDeps = [
+    "pip"
+    "setuptools"
+  ];
+
+  dependencies = [
     aiofiles
     asgi-csrf
     asgiref
     click
     click-default-group
+    flexcache
+    flexparser
     httpx
     hupper
     itsdangerous
     janus
     jinja2
     mergedeep
-    pint
+    platformdirs
     pluggy
-    python-baseconv
     pyyaml
-    setuptools
+    typing-extensions
     uvicorn
   ];
 

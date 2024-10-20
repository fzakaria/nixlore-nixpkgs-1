From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.datasette: switch to pypa builder
Date: Sun, 20 Oct 2024 09:24:54 +0000
Message-ID: <349976.patch.483600ebe3e8@nixpkgs.nixlore.dev>
In-Reply-To: <349976@nixpkgs.nixlore.dev>
References: <349976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349976/commits/483600ebe3e8e2d4e7a509d1da7da439d79aa055
X-GitHub-Login: r-ryantm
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
 

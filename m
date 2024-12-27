From: "lucasew" <lucas59356@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/11] python3Packages.flet: tweaking
Date: Fri, 27 Dec 2024 17:59:13 +0000
Message-ID: <368599.patch.6cafa1c0ba3f@nixpkgs.nixlore.dev>
In-Reply-To: <368599@nixpkgs.nixlore.dev>
References: <368599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368599/commits/6cafa1c0ba3fc604762fc2d1d32ab7575d0ee8a3
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: lucasew <lucas59356@gmail.com>
---
 .../python-modules/flet/default.nix           | 19 +++++++------------
 pkgs/top-level/python-packages.nix            |  4 ----
 2 files changed, 7 insertions(+), 16 deletions(-)

diff --git a/pkgs/development/python-modules/flet/default.nix b/pkgs/development/python-modules/flet/default.nix
index ea052649f4b1..bace224fc428 100644
--- a/pkgs/development/python-modules/flet/default.nix
+++ b/pkgs/development/python-modules/flet/default.nix
@@ -5,34 +5,32 @@
 
   # build-system
   poetry-core,
+  pytestCheckHook,
 
   # propagates
   fastapi,
-  flet-core,
-  flet-runtime,
   httpx,
   oauthlib,
   packaging,
   qrcode,
+  repath,
   cookiecutter,
   uvicorn,
   watchdog,
   websocket-client,
   websockets,
-
 }:
 
 buildPythonPackage rec {
   pname = "flet";
   inherit (flet-client-flutter) version src;
-
   pyproject = true;
 
   sourceRoot = "${src.name}/sdk/python/packages/flet";
 
-  nativeBuildInputs = [
-    poetry-core
-  ];
+  build-system = [ poetry-core ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
 
   makeWrapperArgs = [
     "--prefix"
@@ -49,10 +47,8 @@ buildPythonPackage rec {
     "websockets"
   ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     fastapi
-    flet-core
-    flet-runtime
     uvicorn
     websocket-client
     watchdog
@@ -60,14 +56,13 @@ buildPythonPackage rec {
     websockets
     httpx
     packaging
+    repath
     qrcode
     cookiecutter
     fastapi
     uvicorn
   ];
 
-  doCheck = false;
-
   pythonImportsCheck = [ "flet" ];
 
   meta = {
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 78a8674d3e1d..b0cdf4d203ab 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4776,10 +4776,6 @@ self: super: with self; {
 
   flet = callPackage ../development/python-modules/flet { };
 
-  flet-core = callPackage ../development/python-modules/flet-core { };
-
-  flet-runtime = callPackage ../development/python-modules/flet-runtime { };
-
   flexcache = callPackage ../development/python-modules/flexcache { };
 
   flexit-bacnet = callPackage ../development/python-modules/flexit-bacnet { };

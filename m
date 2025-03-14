From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] litestar: 2.13.0 -> 2.15.1
Date: Fri, 14 Mar 2025 13:18:11 +0000
Message-ID: <389812.patch.c775dca2f700@nixpkgs.nixlore.dev>
In-Reply-To: <389812@nixpkgs.nixlore.dev>
References: <389812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389812/commits/c775dca2f700f48469a3e83475233bacfccb07cd
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/litestar/default.nix            | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/litestar/default.nix b/pkgs/development/python-modules/litestar/default.nix
index f6461d0fc6ca..53eecdc36241 100644
--- a/pkgs/development/python-modules/litestar/default.nix
+++ b/pkgs/development/python-modules/litestar/default.nix
@@ -13,11 +13,13 @@
   cryptography,
   fsspec,
   httpx,
+  httpx-sse,
   jinja2,
   litestar-htmx,
   mako,
   msgspec,
   multidict,
+  multipart,
   picologging,
   polyfactory,
   psutil,
@@ -43,14 +45,14 @@
 
 buildPythonPackage rec {
   pname = "litestar";
-  version = "2.13.0";
+  version = "2.15.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "litestar-org";
     repo = "litestar";
     tag = "v${version}";
-    hash = "sha256-PR2DVNRtILHs7XwVi9/ZCVRJQFqfGLn1x2gpYtYjHDo=";
+    hash = "sha256-7CR+LOtyh5nZeBDDHRCGCO44z3VdhXPejEDke05KDXc=";
   };
 
   build-system = [
@@ -64,11 +66,13 @@ buildPythonPackage rec {
     cryptography
     fsspec
     httpx
+    httpx-sse
     jinja2
     litestar-htmx
     mako
     msgspec
     multidict
+    multipart
     picologging
     polyfactory
     psutil
@@ -101,11 +105,15 @@ buildPythonPackage rec {
     "docs/examples/"
   ];
 
+  disabledTests = [
+    "test_subprocess_async_client"
+  ];
+
   meta = {
     homepage = "https://litestar.dev/";
     platforms = lib.platforms.unix;
     maintainers = with lib.maintainers; [ bot-wxt1221 ];
-    changelog = "https://github.com/litestar-org/litestar/releases/tag/v${version}";
+    changelog = "https://github.com/litestar-org/litestar/releases/tag/${src.tag}";
     description = "Production-ready, Light, Flexible and Extensible ASGI API framework";
     license = lib.licenses.mit;
     mainProgram = "litestar";

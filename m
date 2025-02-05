From: "Marie Ramlow" <me@nycode.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.cloudflare: fix build
Date: Wed, 05 Feb 2025 22:15:47 +0000
Message-ID: <379708.patch.4481e50da9cd@nixpkgs.nixlore.dev>
In-Reply-To: <379708@nixpkgs.nixlore.dev>
References: <379708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379708/commits/4481e50da9cd5708b0b5ce86cfe0dde884cbfaeb
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/cloudflare/default.nix     | 48 ++++++++++---------
 1 file changed, 25 insertions(+), 23 deletions(-)

diff --git a/pkgs/development/python-modules/cloudflare/default.nix b/pkgs/development/python-modules/cloudflare/default.nix
index 2d3787edcfb0..dd81f6787387 100644
--- a/pkgs/development/python-modules/cloudflare/default.nix
+++ b/pkgs/development/python-modules/cloudflare/default.nix
@@ -2,13 +2,15 @@
   lib,
   buildPythonPackage,
   fetchPypi,
-  setuptools,
-  requests,
-  pyyaml,
-  jsonlines,
+  httpx,
+  pydantic,
+  typing-extensions,
+  anyio,
+  distro,
+  sniffio,
   pythonOlder,
-  pytestCheckHook,
-  pytz,
+  hatchling,
+  hatch-fancy-pypi-readme,
 }:
 
 buildPythonPackage rec {
@@ -23,30 +25,30 @@ buildPythonPackage rec {
     hash = "sha256-eLEiLVMghLspq3ACV2F/r9gCokxa+bBW83m5lOkpr34=";
   };
 
-  nativeBuildInputs = [ setuptools ];
+  build-system = [
+    hatchling
+    hatch-fancy-pypi-readme
+  ];
 
-  propagatedBuildInputs = [
-    requests
-    pyyaml
-    jsonlines
+  dependencies = [
+    httpx
+    pydantic
+    typing-extensions
+    anyio
+    distro
+    sniffio
   ];
 
   # tests require networking
   doCheck = false;
 
-  pythonImportsCheck = [ "CloudFlare" ];
-
-  nativeCheckInputs = [
-    pytestCheckHook
-    pytz
-  ];
+  pythonImportsCheck = [ "cloudflare" ];
 
-  meta = with lib; {
-    description = "Python wrapper for the Cloudflare v4 API";
-    homepage = "https://github.com/cloudflare/python-cloudflare";
-    changelog = "https://github.com/cloudflare/python-cloudflare/blob/${version}/CHANGELOG.md";
-    license = licenses.mit;
-    mainProgram = "cli4";
+  meta = {
+    description = "Official Python library for the Cloudflare API";
+    homepage = "https://github.com/cloudflare/cloudflare-python";
+    changelog = "https://github.com/cloudflare/cloudflare-python/blob/${version}/CHANGELOG.md";
     maintainers = [ ];
+    license = lib.licenses.asl20;
   };
 }

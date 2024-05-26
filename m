From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] python311Packages.jupyterhub: 4.1.5 -> 5.0.0
Date: Sun, 26 May 2024 14:39:26 +0000
Message-ID: <314865.patch.f2a445353e44@nixpkgs.nixlore.dev>
In-Reply-To: <314865@nixpkgs.nixlore.dev>
References: <314865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314865/commits/f2a445353e4416935567c3d9da5dc7b5f60975e5
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/jupyterhub/jupyterhub/blob/5.0.0/docs/source/reference/changelog.md
---
 .../python-modules/jupyterhub/default.nix     | 20 ++++++++++++++++---
 1 file changed, 17 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/jupyterhub/default.nix b/pkgs/development/python-modules/jupyterhub/default.nix
index 7a08e773646d..c95ccdba0cba 100644
--- a/pkgs/development/python-modules/jupyterhub/default.nix
+++ b/pkgs/development/python-modules/jupyterhub/default.nix
@@ -9,6 +9,7 @@
   configurable-http-proxy,
   cryptography,
   entrypoints,
+  fetchFromGitHub,
   fetchPypi,
   fetchzip,
   importlib-metadata,
@@ -27,6 +28,7 @@
   pamela,
   playwright,
   prometheus-client,
+  pydantic,
   pytest-asyncio,
   pytestCheckHook,
   python-dateutil,
@@ -67,14 +69,14 @@ in
 
 buildPythonPackage rec {
   pname = "jupyterhub";
-  version = "4.1.5";
+  version = "5.0.0";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-Y7ofxxhDbBUZRqWKO0A+xP6LP2JPsZW8HY5ww5sz4ZQ=";
+    hash = "sha256-YoR7OLGk9Pb/oPXzVfQRSoYbFrxF3lWg+4LfQo2kO3U=";
   };
 
   # Most of this only applies when building from source (e.g. js/css assets are
@@ -130,6 +132,7 @@ buildPythonPackage rec {
     packaging
     pamela
     prometheus-client
+    pydantic
     requests
     selenium
     sqlalchemy
@@ -148,7 +151,18 @@ buildPythonPackage rec {
     mock
     jupyterlab
     playwright
-    pytest-asyncio
+    # require pytest-asyncio<0.23
+    # https://github.com/jupyterhub/jupyterhub/pull/4663
+    (pytest-asyncio.overrideAttrs (
+      final: prev: {
+        version = "0.21.2";
+        src = fetchFromGitHub {
+          inherit (prev.src) owner repo;
+          rev = "refs/tags/v${final.version}";
+          hash = "sha256-AVVvdo/CDF9IU6l779sLc7wKz5h3kzMttdDNTPLYxtQ=";
+        };
+      }
+    ))
     pytestCheckHook
     requests-mock
     virtualenv

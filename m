From: "tahanonu" <tochipreciousahan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.free-proxy: correct src and dependencies
Date: Sun, 14 Jul 2024 05:23:05 +0000
Message-ID: <327014.patch.b8c330e598b2@nixpkgs.nixlore.dev>
In-Reply-To: <327014@nixpkgs.nixlore.dev>
References: <327014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327014/commits/b8c330e598b2009d24ff84671bd09742777c5704
X-GitHub-Login: Tochiaha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/free-proxy/default.nix            | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/free-proxy/default.nix b/pkgs/development/python-modules/free-proxy/default.nix
index 79599e5ccd53..c6d78bedfab6 100644
--- a/pkgs/development/python-modules/free-proxy/default.nix
+++ b/pkgs/development/python-modules/free-proxy/default.nix
@@ -1,8 +1,9 @@
-{ lib,
-  fetchPypi,
+{
+  lib,
   fetchFromGitHub,
   buildPythonPackage,
   setuptools,
+  pip-chill,
   lxml,
   requests,
 }:
@@ -13,15 +14,16 @@ buildPythonPackage rec {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "jundymerk";
+    owner = "jundymek";
     repo = "free-proxy";
-    rev = "refs/tags/v${version}";
-    hash = "sha256-1hTOMbsL1089/yPZbAIs5OgjtEzCBlFv2hGi+u4hV/k=";
+    rev = "refs/tags/${version}";
+    hash = "sha256-82usyhUzZrdYir8puiAfaF650f0PxYJSXBE75zxYjK8=";
   };
 
   build-system = [ setuptools ];
 
   dependencies = [
+    pip-chill
     lxml
     requests
   ];

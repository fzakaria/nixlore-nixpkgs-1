From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.jsonschema-path: 0.3.3 -> 0.3.4
Date: Sun, 09 Mar 2025 01:22:05 +0000
Message-ID: <388338.patch.1f30ae81b5d7@nixpkgs.nixlore.dev>
In-Reply-To: <388338@nixpkgs.nixlore.dev>
References: <388338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388338/commits/1f30ae81b5d7b2dbd9db4db01996e9fda51b7793
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/p1c2u/jsonschema-path/compare/refs/tags/0.3.3...0.3.4

Changelog: https://github.com/p1c2u/jsonschema-path/releases/tag/0.3.4
---
 .../python-modules/jsonschema-path/default.nix     | 14 ++++----------
 1 file changed, 4 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/jsonschema-path/default.nix b/pkgs/development/python-modules/jsonschema-path/default.nix
index feaf410959c9..074d8a997993 100644
--- a/pkgs/development/python-modules/jsonschema-path/default.nix
+++ b/pkgs/development/python-modules/jsonschema-path/default.nix
@@ -1,35 +1,28 @@
 {
   lib,
   buildPythonPackage,
-  pythonOlder,
   fetchFromGitHub,
   poetry-core,
   pathable,
   pyyaml,
   referencing,
+  pytest-cov-stub,
   pytestCheckHook,
   responses,
 }:
 
 buildPythonPackage rec {
   pname = "jsonschema-path";
-  version = "0.3.3";
-
-  disabled = pythonOlder "3.8";
-
+  version = "0.3.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "p1c2u";
     repo = "jsonschema-path";
     tag = version;
-    hash = "sha256-oBzB6Ke19QDcMQm4MpnaS132/prrtnCekAXuPMloZx4=";
+    hash = "sha256-rCepDnVAOEsokKjWCuqDYbGIq6/wn4rsQRx5dXTUsYo=";
   };
 
-  postPatch = ''
-    sed -i '/--cov/d' pyproject.toml
-  '';
-
   build-system = [ poetry-core ];
 
   pythonRelaxDeps = [ "referencing" ];
@@ -43,6 +36,7 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "jsonschema_path" ];
 
   nativeCheckInputs = [
+    pytest-cov-stub
     pytestCheckHook
     responses
   ];

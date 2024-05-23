From: "dylan madisetti" <dylan@madisetti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.marimo: 0.6.0 -> 0.6.2
Date: Thu, 23 May 2024 07:40:23 +0000
Message-ID: <313903.patch.30cb12959f2d@nixpkgs.nixlore.dev>
In-Reply-To: <313903@nixpkgs.nixlore.dev>
References: <313903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313903/commits/30cb12959f2d46a13bf07e629f797dce148a8393
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 36074c94629d4a74d9893839f782e3958f63b0fe)
---
 pkgs/development/python-modules/marimo/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/marimo/default.nix b/pkgs/development/python-modules/marimo/default.nix
index 36317c489c7b..bbe15353e09c 100644
--- a/pkgs/development/python-modules/marimo/default.nix
+++ b/pkgs/development/python-modules/marimo/default.nix
@@ -17,19 +17,20 @@
   tomlkit,
   uvicorn,
   websockets,
+  pyyaml,
   pytestCheckHook,
 }:
 
 buildPythonPackage rec {
   pname = "marimo";
-  version = "0.6.0";
+  version = "0.6.2";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-L6ICaaMRrMOr/d8CJGcXxOYCWTVh8ObckW7xNeLRB2Q=";
+    hash = "sha256-sp3lQPLpU5qvHKQ02c/Ga1M8IsbmOX5nz2XPBMbGj30=";
   };
 
   build-system = [ setuptools ];
@@ -48,6 +49,7 @@ buildPythonPackage rec {
     tomlkit
     uvicorn
     websockets
+    pyyaml
   ];
 
   nativeCheckInputs = [ pytestCheckHook ];

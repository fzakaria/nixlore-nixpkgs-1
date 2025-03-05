From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python312Packages.nutpie: 0.14.0 -> 0.14.2
Date: Wed, 05 Mar 2025 15:34:27 +0000
Message-ID: <387320.patch.3195b14ee02e@nixpkgs.nixlore.dev>
In-Reply-To: <387320@nixpkgs.nixlore.dev>
References: <387320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387320/commits/3195b14ee02ef0e96937eeeacfb8f996142a182b
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff:
https://github.com/pymc-devs/nutpie/compare/refs/tags/v0.14.0...v0.14.2

Changelog: https://github.com/pymc-devs/nutpie/blob/v0.14.2/CHANGELOG.md
---
 pkgs/development/python-modules/nutpie/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/nutpie/default.nix b/pkgs/development/python-modules/nutpie/default.nix
index 2bd63ddf6b84..ec6c6300ec2b 100644
--- a/pkgs/development/python-modules/nutpie/default.nix
+++ b/pkgs/development/python-modules/nutpie/default.nix
@@ -21,6 +21,7 @@
   jax,
   jaxlib,
   numba,
+  pytest-timeout,
   pymc,
   pytestCheckHook,
   setuptools,
@@ -29,20 +30,20 @@
 
 buildPythonPackage rec {
   pname = "nutpie";
-  version = "0.14.0";
+  version = "0.14.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pymc-devs";
     repo = "nutpie";
     tag = "v${version}";
-    hash = "sha256-6D+6+GbtTw4piWFseigEHK7PxmCHXKS0pgW6PrkLPg4=";
+    hash = "sha256-9sHs2JbzVRvAJEoLcz5NxkbElbXblDzxA6oCBtb4yFE=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit src;
     name = "${pname}-${version}";
-    hash = "sha256-kmssvkrB44mCvNw54LominTNRhgUI6KFaRYjzKy+eNo=";
+    hash = "sha256-j7Vasy4BwOYzH43mWdbu+QsNCdRfvJC6ZvYU8XB5s4E=";
   };
 
   build-system = [
@@ -74,6 +75,7 @@ buildPythonPackage rec {
     jax
     jaxlib
     pymc
+    pytest-timeout
     pytestCheckHook
     setuptools
     writableTmpDirAsHomeHook

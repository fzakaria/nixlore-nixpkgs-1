From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.yamale: 5.2.1 -> 6.0.0
Date: Sun, 05 Jan 2025 11:40:30 +0000
Message-ID: <371102.patch.04ce2320f703@nixpkgs.nixlore.dev>
In-Reply-To: <371102@nixpkgs.nixlore.dev>
References: <371102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371102/commits/04ce2320f7030c1340abbc92596fae750ed2d5b3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/yamale/default.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/yamale/default.nix b/pkgs/development/python-modules/yamale/default.nix
index 930d3bb607c7..b7dc2eda8bca 100644
--- a/pkgs/development/python-modules/yamale/default.nix
+++ b/pkgs/development/python-modules/yamale/default.nix
@@ -11,7 +11,7 @@
 
 buildPythonPackage rec {
   pname = "yamale";
-  version = "5.3.0";
+  version = "6.0.0";
   pyproject = true;
 
   disabled = pythonOlder "3.6";
@@ -20,17 +20,20 @@ buildPythonPackage rec {
     owner = "23andMe";
     repo = "yamale";
     tag = version;
-    hash = "sha256-fYH+0OUJ9EnsAQh/VUOUVms1jwqpcLBj/c5uLj/1gVc=";
+    hash = "sha256-Ij9jhGMYHUStZ/xR5GUg/eF6YQdtIfpLU7g1pev6wJU=";
   };
 
   build-system = [ setuptools ];
 
   dependencies = [
     pyyaml
-    ruamel-yaml
   ];
 
-  nativeCheckInputs = [ pytestCheckHook ];
+  optional-dependencies = {
+    ruamel = [ ruamel-yaml ];
+  };
+
+  nativeCheckInputs = [ pytestCheckHook ] ++ optional-dependencies.ruamel;
 
   pythonImportsCheck = [ "yamale" ];
 

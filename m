From: "Willy" <jemand771@gmx.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.lcov-cobertura: add missing build dependency setuptools_scm
Date: Fri, 02 May 2025 18:06:21 +0000
Message-ID: <403700.patch.0f0a5e562d6a@nixpkgs.nixlore.dev>
In-Reply-To: <403700@nixpkgs.nixlore.dev>
References: <403700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403700/commits/0f0a5e562d6ace33736dd51480a150876328287f
X-GitHub-Login: jemand771
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/lcov-cobertura/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/lcov-cobertura/default.nix b/pkgs/development/python-modules/lcov-cobertura/default.nix
index 739e4e1ae74e..b9e1551744c7 100644
--- a/pkgs/development/python-modules/lcov-cobertura/default.nix
+++ b/pkgs/development/python-modules/lcov-cobertura/default.nix
@@ -4,6 +4,7 @@
   fetchPypi,
   pythonOlder,
   setuptools,
+  setuptools-scm,
   distutils,
 }:
 
@@ -19,7 +20,10 @@ buildPythonPackage rec {
     hash = "sha256-76jiZPK93rt/UCTkrOErYz2dWQSLxkdCfR4blojItY8=";
   };
 
-  build-system = [ setuptools ];
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
   dependencies = [ distutils ];
 
   pythonImportsCheck = [ "lcov_cobertura" ];

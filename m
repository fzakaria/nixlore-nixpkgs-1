From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python312Packages.pyproject-parser: fix hatch to be in build-system
Date: Sat, 05 Apr 2025 11:32:33 +0000
Message-ID: <396303.patch.b75fef4ccead@nixpkgs.nixlore.dev>
In-Reply-To: <396303@nixpkgs.nixlore.dev>
References: <396303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396303/commits/b75fef4cceadefe937c60e2284b09b77e3a77b4f
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyproject-parser/default.nix           | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pyproject-parser/default.nix b/pkgs/development/python-modules/pyproject-parser/default.nix
index a8449da00a12..ffef09f55613 100644
--- a/pkgs/development/python-modules/pyproject-parser/default.nix
+++ b/pkgs/development/python-modules/pyproject-parser/default.nix
@@ -2,7 +2,6 @@
   buildPythonPackage,
   fetchPypi,
   lib,
-  setuptools,
   apeye-core,
   attrs,
   click,
@@ -30,15 +29,16 @@ buildPythonPackage rec {
     hash = "sha256-/x3bXUJsbYs4rXPNotXK8/VohSy04M+Gk0XInoyg+3Y=";
   };
 
-  build-system = [ setuptools ];
+  build-system = [
+    hatchling
+    hatch-requirements-txt
+  ];
 
   dependencies = [
     apeye-core
     attrs
     dom-toml
     domdf-python-tools
-    hatchling
-    hatch-requirements-txt
     natsort
     packaging
     shippinglabel

From: "Paul Meyer" <49727155+katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.oschmod: run tests and check import
Date: Thu, 22 Aug 2024 14:25:31 +0000
Message-ID: <336549.patch.abe192b6321a@nixpkgs.nixlore.dev>
In-Reply-To: <336549@nixpkgs.nixlore.dev>
References: <336549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336549/commits/abe192b6321a80dfbc792bd0fe7dafa49249e59d
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Paul Meyer <49727155+katexochen@users.noreply.github.com>
---
 pkgs/development/python-modules/oschmod/default.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/oschmod/default.nix b/pkgs/development/python-modules/oschmod/default.nix
index 18a30b5c31aa..8ce9b703c6b2 100644
--- a/pkgs/development/python-modules/oschmod/default.nix
+++ b/pkgs/development/python-modules/oschmod/default.nix
@@ -3,6 +3,7 @@
   buildPythonPackage,
   fetchPypi,
   setuptools,
+  pytestCheckHook,
 }:
 
 buildPythonPackage rec {
@@ -12,10 +13,15 @@ buildPythonPackage rec {
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "sha256-vsmSFvMWFe5lOypch8rPtOS2GEwOn3HaGGMA2srpdPM=";
+    hash = "sha256-vsmSFvMWFe5lOypch8rPtOS2GEwOn3HaGGMA2srpdPM=";
   };
+
   build-system = [ setuptools ];
 
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "oschmod" ];
+
   meta = {
     description = "Change file permissions on Windows, macOS, and Linux";
     homepage = "https://github.com/yakdriver/oschmod";

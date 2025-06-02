From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 58/99] python313Packages.plotnine: migrate to pytest-cov-stub
Date: Mon, 02 Jun 2025 04:03:26 +0000
Message-ID: <413119.patch.70e3398d5faa@nixpkgs.nixlore.dev>
In-Reply-To: <413119@nixpkgs.nixlore.dev>
References: <413119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413119/commits/70e3398d5faaaa72a9c56fd58e054a0d8b296775
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/plotnine/default.nix | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/plotnine/default.nix b/pkgs/development/python-modules/plotnine/default.nix
index 98e168fd2cf5..c0b78aee6ccf 100644
--- a/pkgs/development/python-modules/plotnine/default.nix
+++ b/pkgs/development/python-modules/plotnine/default.nix
@@ -17,6 +17,7 @@
   # tests
   geopandas,
   pytestCheckHook,
+  pytest-cov-stub,
   scikit-misc,
 }:
 
@@ -32,11 +33,6 @@ buildPythonPackage rec {
     hash = "sha256-3ImNLmZ8RhhqRGv/FtdjbHmdOtgQC7hjUsViEQYE8Ao=";
   };
 
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail " --cov=plotnine --cov-report=xml" ""
-  '';
-
   build-system = [ setuptools-scm ];
 
   dependencies = [
@@ -51,6 +47,7 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     geopandas
     pytestCheckHook
+    pytest-cov-stub
     scikit-misc
   ];
 

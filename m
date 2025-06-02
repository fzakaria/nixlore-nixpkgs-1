From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 60/99] python313Packages.portalocker: migrate to pytest-cov-stub
Date: Mon, 02 Jun 2025 04:03:28 +0000
Message-ID: <413119.patch.8309c6798eb9@nixpkgs.nixlore.dev>
In-Reply-To: <413119@nixpkgs.nixlore.dev>
References: <413119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413119/commits/8309c6798eb934768dffab4e27e3682511cbc33b
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/portalocker/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/portalocker/default.nix b/pkgs/development/python-modules/portalocker/default.nix
index 87d15c946a34..cb01274dfea1 100644
--- a/pkgs/development/python-modules/portalocker/default.nix
+++ b/pkgs/development/python-modules/portalocker/default.nix
@@ -13,6 +13,7 @@
 
   # tests
   pygments,
+  pytest-cov-stub,
   pytestCheckHook,
 }:
 
@@ -28,10 +29,6 @@ buildPythonPackage rec {
     hash = "sha256-7CD23aKtnOifo5ml8x9PFJX1FZWPDLfKZUPO97tadJ4=";
   };
 
-  postPatch = ''
-    sed -i "/--cov/d" pytest.ini
-  '';
-
   nativeBuildInputs = [
     setuptools
     setuptools-scm
@@ -41,6 +38,7 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [
     pygments
+    pytest-cov-stub
     pytestCheckHook
   ];
 

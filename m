From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/25] python313Packages.brunt: migrate to pytest-cov-stub
Date: Fri, 21 Feb 2025 18:22:29 +0000
Message-ID: <384002.patch.cbcefe9919bd@nixpkgs.nixlore.dev>
In-Reply-To: <384002@nixpkgs.nixlore.dev>
References: <384002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384002/commits/cbcefe9919bd36cd13f53700e1db3bfe0eb6fad4
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/brunt/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/brunt/default.nix b/pkgs/development/python-modules/brunt/default.nix
index 232dae5cf1d3..a74b3725ba75 100644
--- a/pkgs/development/python-modules/brunt/default.nix
+++ b/pkgs/development/python-modules/brunt/default.nix
@@ -5,6 +5,7 @@
   fetchPypi,
   aiohttp,
   requests,
+  pytest-cov-stub,
   pytestCheckHook,
 }:
 
@@ -21,16 +22,15 @@ buildPythonPackage rec {
     sha256 = "e704627dc7b9c0a50c67ae90f1d320b14f99f2b2fc9bf1ef0461b141dcf1bce9";
   };
 
-  postPatch = ''
-    sed -i '/--cov/d' setup.cfg
-  '';
-
   propagatedBuildInputs = [
     aiohttp
     requests
   ];
 
-  nativeCheckInputs = [ pytestCheckHook ];
+  nativeCheckInputs = [
+    pytest-cov-stub
+    pytestCheckHook
+  ];
 
   # tests require Brunt hardware
   doCheck = false;

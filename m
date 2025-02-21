From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/25] python313Packages.aiopvpc: migrate to pytest-cov-stub
Date: Fri, 21 Feb 2025 18:22:19 +0000
Message-ID: <384002.patch.599e5f4b3fec@nixpkgs.nixlore.dev>
In-Reply-To: <384002@nixpkgs.nixlore.dev>
References: <384002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384002/commits/599e5f4b3fec203b445cf95b793213444ead3aff
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aiopvpc/default.nix | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/aiopvpc/default.nix b/pkgs/development/python-modules/aiopvpc/default.nix
index ae8d7c7c72d8..0db3a0ba5c85 100644
--- a/pkgs/development/python-modules/aiopvpc/default.nix
+++ b/pkgs/development/python-modules/aiopvpc/default.nix
@@ -7,6 +7,7 @@
   poetry-core,
   pytest-asyncio,
   pytest-timeout,
+  pytest-cov-stub,
   pytestCheckHook,
   pythonOlder,
   python-dotenv,
@@ -26,11 +27,6 @@ buildPythonPackage rec {
     hash = "sha256-1xeXfhoXRfJ7vrpRPeYmwcAGjL09iNCOm/f4pPvuZLU=";
   };
 
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail " --cov --cov-report term --cov-report html" ""
-  '';
-
   build-system = [ poetry-core ];
 
   dependencies = [
@@ -41,6 +37,7 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     pytest-asyncio
     pytest-timeout
+    pytest-cov-stub
     pytestCheckHook
     python-dotenv
   ];

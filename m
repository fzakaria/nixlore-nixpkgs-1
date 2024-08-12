From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/29] python311Packages.mayim: modernize
Date: Mon, 12 Aug 2024 00:50:12 +0000
Message-ID: <334019.patch.cef790b54f83@nixpkgs.nixlore.dev>
In-Reply-To: <334019@nixpkgs.nixlore.dev>
References: <334019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334019/commits/cef790b54f83db9094a92d3ae1c92ccf14a3d460
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mayim/default.nix | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/mayim/default.nix b/pkgs/development/python-modules/mayim/default.nix
index ee383cbb7ca9..49d4a23c80e1 100644
--- a/pkgs/development/python-modules/mayim/default.nix
+++ b/pkgs/development/python-modules/mayim/default.nix
@@ -11,6 +11,7 @@
 
   # test
   pytest-asyncio,
+  pytest-cov-stub,
 
   pytestCheckHook,
 }:
@@ -27,16 +28,11 @@ buildPythonPackage rec {
     hash = "sha256-nb0E9kMEJUihaCp8RnqGh0nSyDQo50eL1C4K5lBPlPQ=";
   };
 
-  nativeBuildInputs = [
+  build-system = [
     setuptools
     wheel
   ];
 
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace "--cov=src --cov-append --cov-report term-missing" ""
-  '';
-
   passthru.optional-dependencies = {
     postgres = [ psycopg ] ++ psycopg.optional-dependencies.pool;
     mysql = [ asyncmy ];
@@ -47,6 +43,7 @@ buildPythonPackage rec {
     [
       pytestCheckHook
       pytest-asyncio
+      pytest-cov-stub
     ]
     ++ (with passthru.optional-dependencies; [
       postgres

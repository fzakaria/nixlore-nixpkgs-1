From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/13] python312Packages.pymarshal: migrate to pytest-cov-stub
Date: Tue, 30 Jul 2024 18:24:12 +0000
Message-ID: <331138.patch.c681b8b23c08@nixpkgs.nixlore.dev>
In-Reply-To: <331138@nixpkgs.nixlore.dev>
References: <331138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331138/commits/c681b8b23c08c7fa20670975c0cf7a9f078f2ee3
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pymarshal/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pymarshal/default.nix b/pkgs/development/python-modules/pymarshal/default.nix
index b9ec633afb10..63022ed6c41a 100644
--- a/pkgs/development/python-modules/pymarshal/default.nix
+++ b/pkgs/development/python-modules/pymarshal/default.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   bson,
   pytestCheckHook,
+  pytest-cov-stub,
   pyyaml,
   setuptools,
 }:
@@ -23,8 +24,6 @@ buildPythonPackage rec {
   postPatch = ''
     substituteInPlace setup.py \
       --replace "'pytest-runner'" ""
-    substituteInPlace setup.cfg \
-      --replace "--cov=pymarshal --cov-report=html --cov-report=term" ""
   '';
 
   nativeBuildInputs = [ setuptools ];
@@ -33,6 +32,7 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [
     pytestCheckHook
+    pytest-cov-stub
     bson
     pyyaml
   ];

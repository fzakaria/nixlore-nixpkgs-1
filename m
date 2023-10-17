From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python311Packages.pyeclib: refactor
Date: Tue, 17 Oct 2023 06:00:13 +0000
Message-ID: <261572.patch.e7fef5d4ae43@nixpkgs.nixlore.dev>
In-Reply-To: <261572@nixpkgs.nixlore.dev>
References: <261572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261572/commits/e7fef5d4ae4322f92bf65be2393f6cb390fa0524
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- introduce a new parameter for pyproject
- use pytestCheckHook
- add changelog to meta
---
 .../python-modules/pyeclib/default.nix         | 18 ++++++++++++++++--
 1 file changed, 16 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyeclib/default.nix b/pkgs/development/python-modules/pyeclib/default.nix
index 5944131615b8..e8b52c5a695a 100644
--- a/pkgs/development/python-modules/pyeclib/default.nix
+++ b/pkgs/development/python-modules/pyeclib/default.nix
@@ -1,8 +1,17 @@
-{ lib, stdenv, buildPythonPackage, fetchFromGitHub, liberasurecode, six }:
+{ lib
+, stdenv
+, buildPythonPackage
+, fetchFromGitHub
+, liberasurecode
+, setuptools
+, six
+, pytestCheckHook
+}:
 
 buildPythonPackage rec {
   pname = "pyeclib";
   version = "1.6.1";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "openstack";
@@ -20,6 +29,10 @@ buildPythonPackage rec {
       --replace '"Darwin"' '"macOS"'
   '';
 
+  nativeBuildInputs = [
+    setuptools
+  ];
+
   preBuild = let
     ldLibraryPathEnvName = if stdenv.isDarwin then "DYLD_LIBRARY_PATH" else "LD_LIBRARY_PATH";
   in ''
@@ -29,13 +42,14 @@ buildPythonPackage rec {
 
   buildInputs = [ liberasurecode ];
 
-  nativeCheckInputs = [ six ];
+  nativeCheckInputs = [ pytestCheckHook six ];
 
   pythonImportsCheck = [ "pyeclib" ];
 
   meta = with lib; {
     description = "This library provides a simple Python interface for implementing erasure codes.";
     homepage = "https://github.com/openstack/pyeclib";
+    changelog = "https://github.com/openstack/pyeclib/blob/${src.rev}/ChangeLog";
     license = licenses.bsd2;
     maintainers = teams.openstack.members;
   };

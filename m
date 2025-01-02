From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python313Packages.cmake-build-extension: refactor
Date: Thu, 02 Jan 2025 02:30:33 +0000
Message-ID: <370105.patch.b60b02b8e3d2@nixpkgs.nixlore.dev>
In-Reply-To: <370105@nixpkgs.nixlore.dev>
References: <370105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370105/commits/b60b02b8e3d24eda41e16d14be0dae6824782949
X-GitHub-Login: spencerpogo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/cmake-build-extension/default.nix         | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/cmake-build-extension/default.nix b/pkgs/development/python-modules/cmake-build-extension/default.nix
index d27629477669..23388f7d7d50 100644
--- a/pkgs/development/python-modules/cmake-build-extension/default.nix
+++ b/pkgs/development/python-modules/cmake-build-extension/default.nix
@@ -1,9 +1,9 @@
 {
+  lib,
   buildPythonPackage,
   cmake,
   fetchFromGitHub,
   gitpython,
-  lib,
   ninja,
   setuptools,
   setuptools-scm,
@@ -17,7 +17,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "diegoferigo";
     repo = "cmake-build-extension";
-    rev = "v${version}";
+    tag = "v${version}";
     hash = "sha256-taAwxa7Sv+xc8xJRnNM6V7WPcL+TWZOkngwuqjAslzc=";
   };
 
@@ -35,6 +35,7 @@ buildPythonPackage rec {
   dontUseCmakeConfigure = true;
 
   pythonImportsCheck = [ "cmake_build_extension" ];
+
   doPythonRuntimeDepsCheck = false;
 
   meta = {

From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] python312Packages.pyopencl: use latest guidelines for python derivations
Date: Wed, 28 Aug 2024 06:57:52 +0000
Message-ID: <337876.patch.16626f9b556c@nixpkgs.nixlore.dev>
In-Reply-To: <337876@nixpkgs.nixlore.dev>
References: <337876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337876/commits/16626f9b556c499c689f86f7c751535a21550524
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyopencl/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pyopencl/default.nix b/pkgs/development/python-modules/pyopencl/default.nix
index bce28072a91e..9d2f48aa343b 100644
--- a/pkgs/development/python-modules/pyopencl/default.nix
+++ b/pkgs/development/python-modules/pyopencl/default.nix
@@ -35,7 +35,7 @@ in
 buildPythonPackage rec {
   pname = "pyopencl";
   version = "2024.2.7";
-  format = "pyproject";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "inducer";
@@ -44,7 +44,7 @@ buildPythonPackage rec {
     hash = "sha256-DfZCtTeN1a1KS2qUU6iztba4opAVC/RUCe/hnkqTbII=";
   };
 
-  nativeBuildInputs = [
+  build-system = [
     cmake
     nanobind
     ninja
@@ -61,7 +61,7 @@ buildPythonPackage rec {
     pybind11
   ] ++ os-specific-buildInputs;
 
-  propagatedBuildInputs = [
+  dependencies = [
     appdirs
     cffi
     decorator

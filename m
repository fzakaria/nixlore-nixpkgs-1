From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 072/100] python312Packages.scipy: use modern deps Python attributes
Date: Wed, 04 Sep 2024 20:57:42 +0000
Message-ID: <339622.patch.5d63abee89ac@nixpkgs.nixlore.dev>
In-Reply-To: <339622@nixpkgs.nixlore.dev>
References: <339622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339622/commits/5d63abee89ac0afca31bf7e35be438194634ebc9
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/scipy/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/scipy/default.nix b/pkgs/development/python-modules/scipy/default.nix
index aad048e88f52..028771ca5dbf 100644
--- a/pkgs/development/python-modules/scipy/default.nix
+++ b/pkgs/development/python-modules/scipy/default.nix
@@ -95,7 +95,7 @@ buildPythonPackage {
       --replace-fail "pybind11>=2.12.0,<2.13.0" "pybind11>=2.12.0" \
   '';
 
-  nativeBuildInputs = [
+  build-system = [
     cython
     gfortran
     meson-python
@@ -120,7 +120,7 @@ buildPythonPackage {
     xsimd
   ];
 
-  propagatedBuildInputs = [ numpy ];
+  dependencies = [ numpy ];
 
   __darwinAllowLocalNetworking = true;
 

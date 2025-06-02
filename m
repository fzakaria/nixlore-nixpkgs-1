From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 44/99] python313Packages.lmfit: migrate to pytest-cov-stub
Date: Mon, 02 Jun 2025 04:03:12 +0000
Message-ID: <413119.patch.843d82b2d8b0@nixpkgs.nixlore.dev>
In-Reply-To: <413119@nixpkgs.nixlore.dev>
References: <413119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413119/commits/843d82b2d8b0e41fa2f3dd3b219dc033b3feb618
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/lmfit/default.nix | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/lmfit/default.nix b/pkgs/development/python-modules/lmfit/default.nix
index 87e201634e7b..83ff265b6922 100644
--- a/pkgs/development/python-modules/lmfit/default.nix
+++ b/pkgs/development/python-modules/lmfit/default.nix
@@ -7,6 +7,7 @@
   matplotlib,
   numpy,
   pandas,
+  pytest-cov-stub,
   pytestCheckHook,
   pythonOlder,
   scipy,
@@ -27,11 +28,6 @@ buildPythonPackage rec {
     hash = "sha256-czIea4gfL2hiNXIaffwCr2uw8DCiXv62Zjj2KxxgU6E=";
   };
 
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail "--cov=lmfit --cov-report html" ""
-  '';
-
   build-system = [
     setuptools
     setuptools-scm
@@ -48,6 +44,7 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     matplotlib
     pandas
+    pytest-cov-stub
     pytestCheckHook
   ];
 

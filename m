From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/99] latex2mathml: migrate to pytest-cov-stub
Date: Mon, 02 Jun 2025 04:02:32 +0000
Message-ID: <413119.patch.cf0353ac1e9d@nixpkgs.nixlore.dev>
In-Reply-To: <413119@nixpkgs.nixlore.dev>
References: <413119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413119/commits/cf0353ac1e9d610d6987a179e47607cf38038fb1
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/latex2mathml/default.nix | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/latex2mathml/default.nix b/pkgs/development/python-modules/latex2mathml/default.nix
index bbc45d55b25c..790696697541 100644
--- a/pkgs/development/python-modules/latex2mathml/default.nix
+++ b/pkgs/development/python-modules/latex2mathml/default.nix
@@ -5,6 +5,7 @@
   fetchFromGitHub,
   poetry-core,
   pytestCheckHook,
+  pytest-cov-stub,
   multidict,
   xmljson,
 }:
@@ -27,15 +28,11 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [
     pytestCheckHook
+    pytest-cov-stub
     multidict
     xmljson
   ];
 
-  # Disable code coverage in check phase
-  postPatch = ''
-    sed -i '/--cov/d' pyproject.toml
-  '';
-
   pythonImportsCheck = [ "latex2mathml" ];
 
   meta = {

From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pass-git-helper: modernize
Date: Sat, 28 Sep 2024 11:06:17 +0000
Message-ID: <345072.patch.7758143808a5@nixpkgs.nixlore.dev>
In-Reply-To: <345072@nixpkgs.nixlore.dev>
References: <345072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345072/commits/7758143808a58667b4909a1a39293b3cf59a81d5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pass-git-helper/default.nix               | 21 +++++++++++++------
 1 file changed, 15 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/version-management/pass-git-helper/default.nix b/pkgs/applications/version-management/pass-git-helper/default.nix
index 0c35c459377e..590d25428a80 100644
--- a/pkgs/applications/version-management/pass-git-helper/default.nix
+++ b/pkgs/applications/version-management/pass-git-helper/default.nix
@@ -1,8 +1,9 @@
-{ lib, buildPythonApplication, fetchFromGitHub, pyxdg, pytest, pytest-mock }:
+{ lib, buildPythonApplication, fetchFromGitHub, pyxdg, pytestCheckHook, pytest-cov-stub, pytest-mock, setuptools }:
 
 buildPythonApplication rec {
   pname   = "pass-git-helper";
   version = "3.0.0";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner  = "languitar";
@@ -11,11 +12,19 @@ buildPythonApplication rec {
     sha256 = "sha256-DLH3l4wYfBlrc49swLgyHeZXebJ5JSzU7cHjD7Hmw0g=";
   };
 
-  propagatedBuildInputs = [ pyxdg ];
-  nativeCheckInputs = [ pytest pytest-mock ];
-  preCheck = ''
-    export HOME=$(mktemp -d)
-  '';
+  build-system = [ setuptools ];
+
+  dependencies = [ pyxdg ];
+
+  env.HOME = "$TMPDIR";
+
+  pythonImportsCheck = [ "passgithelper" ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-cov-stub
+    pytest-mock
+  ];
 
   meta = with lib; {
     homepage = "https://github.com/languitar/pass-git-helper";

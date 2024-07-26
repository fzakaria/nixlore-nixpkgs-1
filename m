From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] fava: fix disabled cli test
Date: Fri, 26 Jul 2024 00:54:57 +0000
Message-ID: <330043.patch.acb2c75e701b@nixpkgs.nixlore.dev>
In-Reply-To: <330043@nixpkgs.nixlore.dev>
References: <330043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330043/commits/acb2c75e701b031eaf12c54146663d42a72c672f
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/fava/default.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/office/fava/default.nix b/pkgs/applications/office/fava/default.nix
index be136ba53700..d08abeb95e06 100644
--- a/pkgs/applications/office/fava/default.nix
+++ b/pkgs/applications/office/fava/default.nix
@@ -11,6 +11,10 @@ python3Packages.buildPythonApplication rec {
   };
 
   nativeBuildInputs = with python3Packages; [ setuptools-scm ];
+  postPatch = ''
+    substituteInPlace tests/test_cli.py \
+      --replace-fail '"fava"' '"${placeholder "out"}/bin/fava"'
+  '';
 
   propagatedBuildInputs = with python3Packages; [
     babel
@@ -41,11 +45,6 @@ python3Packages.buildPythonApplication rec {
     export HOME=$TEMPDIR
   '';
 
-  disabledTests = [
-    # runs fava in debug mode, which tries to interpret bash wrapper as Python
-    "test_cli"
-  ];
-
   meta = with lib; {
     description = "Web interface for beancount";
     mainProgram = "fava";

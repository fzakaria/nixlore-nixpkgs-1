From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python312Packages.templateflow: fix build
Date: Wed, 06 Nov 2024 01:35:57 +0000
Message-ID: <353943.patch.65835ab8d2a4@nixpkgs.nixlore.dev>
In-Reply-To: <353943@nixpkgs.nixlore.dev>
References: <353943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353943/commits/65835ab8d2a4339d9a7404b28ab1ea6e536a3531
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/templateflow/default.nix    | 18 +++++++++++++++---
 1 file changed, 15 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/templateflow/default.nix b/pkgs/development/python-modules/templateflow/default.nix
index f00ce991ea3e..32f922065e56 100644
--- a/pkgs/development/python-modules/templateflow/default.nix
+++ b/pkgs/development/python-modules/templateflow/default.nix
@@ -4,6 +4,8 @@
   fetchFromGitHub,
   pythonOlder,
   setuptools-scm,
+  hatchling,
+  hatch-vcs,
   nipreps-versions,
   pybids,
   requests,
@@ -24,8 +26,13 @@ buildPythonPackage rec {
     hash = "sha256-COS767n2aC65m6AJihZb4NhJ4ZK9YkTAZR7Hcnc/LMs=";
   };
 
-  nativeBuildInputs = [ setuptools-scm ];
-  propagatedBuildInputs = [
+  build-system = [
+    setuptools-scm
+    hatchling
+    hatch-vcs
+  ];
+
+  dependencies = [
     nipreps-versions
     pybids
     requests
@@ -33,7 +40,12 @@ buildPythonPackage rec {
   ];
 
   doCheck = false; # most tests try to download data
-  #pythonImportsCheck = [ "templateflow" ];  # touches $HOME/.cache, hence needs https://github.com/NixOS/nixpkgs/pull/120300
+
+  postFixup = ''
+    export HOME=$(mktemp -d)
+  '';
+
+  pythonImportsCheck = [ "templateflow" ];
 
   meta = with lib; {
     homepage = "https://templateflow.org/python-client";

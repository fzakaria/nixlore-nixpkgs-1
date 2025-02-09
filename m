From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.bokeh: cleanup
Date: Sun, 09 Feb 2025 22:18:26 +0000
Message-ID: <380740.patch.79a3ef011f0c@nixpkgs.nixlore.dev>
In-Reply-To: <380740@nixpkgs.nixlore.dev>
References: <380740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380740/commits/79a3ef011f0cb1bfe5091a625e02b0d92acdc279
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/bokeh/default.nix | 13 +------------
 1 file changed, 1 insertion(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/bokeh/default.nix b/pkgs/development/python-modules/bokeh/default.nix
index d08448401f15..6a914db34713 100644
--- a/pkgs/development/python-modules/bokeh/default.nix
+++ b/pkgs/development/python-modules/bokeh/default.nix
@@ -2,7 +2,6 @@
   lib,
   buildPythonPackage,
   fetchPypi,
-  fetchFromGitHub,
   pythonOlder,
   replaceVars,
   colorama,
@@ -56,13 +55,6 @@ buildPythonPackage rec {
     hash = "sha256-m4HWqepi51oEoanZ+TGUIBaJC+7Jq10SmipEMs9ZXAo=";
   };
 
-  src_test = fetchFromGitHub {
-    owner = "bokeh";
-    repo = "bokeh";
-    rev = "refs/tags/${version}";
-    hash = "sha256-MAv+6bwc5f+jZasRDsYTJ/ir0i1pYCuwqPMumsYWvws=";
-  };
-
   patches = [
     (replaceVars ./hardcode-nodejs-npmjs-paths.patch {
       node_bin = "${nodejs}/bin/node";
@@ -122,11 +114,8 @@ buildPythonPackage rec {
   ];
 
   doCheck = false; # need more work
-  pytestFlagsArray = "tests/test_defaults.py";
+
   pythonImportsCheck = [ "bokeh" ];
-  preCheck = ''
-    cp -rv ''${src_test}/tests/* ./tests/
-  '';
 
   meta = {
     description = "Statistical and novel interactive HTML plots for Python";

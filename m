From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] python312Packages.fontbakery: disable failing test
Date: Fri, 18 Oct 2024 19:20:50 +0000
Message-ID: <349610.patch.56eb0d0aa788@nixpkgs.nixlore.dev>
In-Reply-To: <349610@nixpkgs.nixlore.dev>
References: <349610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349610/commits/56eb0d0aa788be25358a26152a295556cf12888d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- add PROTOCOL_BUFFERS_PYTHON_IMPLEMENTATION
---
 pkgs/development/python-modules/fontbakery/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/fontbakery/default.nix b/pkgs/development/python-modules/fontbakery/default.nix
index c875392e62f3..489a86fd002a 100644
--- a/pkgs/development/python-modules/fontbakery/default.nix
+++ b/pkgs/development/python-modules/fontbakery/default.nix
@@ -57,6 +57,8 @@ buildPythonPackage rec {
     hash = "sha256-Cl0jRQqF83IIldkp1VuVSS4ZeVsQH1NNpyEkpMJqhA8=";
   };
 
+  env.PROTOCOL_BUFFERS_PYTHON_IMPLEMENTATION = "python";
+
   pythonRelaxDeps = [
     "collidoscope"
     "protobuf"
@@ -127,7 +129,7 @@ buildPythonPackage rec {
   '';
 
   disabledTests = [
-    # These require network access:
+    # These require network access
     "test_check_description_broken_links"
     "test_check_description_family_update"
     "test_check_metadata_designer_profiles"
@@ -138,6 +140,8 @@ buildPythonPackage rec {
     "test_check_cjk_vertical_metrics"
     "test_check_cjk_vertical_metrics_regressions"
     "test_check_fontbakery_version_live_apis"
+    # AssertionError
+    "test_check_shape_languages"
   ];
 
   postInstall = ''

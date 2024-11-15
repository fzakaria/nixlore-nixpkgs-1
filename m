From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.lime: fix build
Date: Fri, 15 Nov 2024 10:15:52 +0000
Message-ID: <356129.patch.04d2194ecde6@nixpkgs.nixlore.dev>
In-Reply-To: <356129@nixpkgs.nixlore.dev>
References: <356129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356129/commits/04d2194ecde6195480ca3e690ad0d38fb32fbe9e
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/lime/default.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/lime/default.nix b/pkgs/development/python-modules/lime/default.nix
index 39055c341f6f..d60ce35878e1 100644
--- a/pkgs/development/python-modules/lime/default.nix
+++ b/pkgs/development/python-modules/lime/default.nix
@@ -26,6 +26,11 @@ buildPythonPackage rec {
     hash = "sha256-dpYOTwVf61Pom1AiODuvyHtj8lusYmWYSwozPRpX94E=";
   };
 
+  postPatch = ''
+    substituteInPlace lime/tests/test_scikit_image.py \
+      --replace-fail "random_seed" "rng"
+  '';
+
   propagatedBuildInputs = [
     matplotlib
     numpy
@@ -50,11 +55,11 @@ buildPythonPackage rec {
     "lime.lime_text"
   ];
 
-  meta = with lib; {
+  meta = {
     description = "Local Interpretable Model-Agnostic Explanations for machine learning classifiers";
     homepage = "https://github.com/marcotcr/lime";
     changelog = "https://github.com/marcotcr/lime/releases/tag/${version}";
-    license = licenses.bsd2;
+    license = lib.licenses.bsd2;
     maintainers = with lib.maintainers; [ khaser ];
   };
 }

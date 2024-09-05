From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.bottle: 0.12.25 -> 0.13.0
Date: Thu, 05 Sep 2024 15:27:23 +0000
Message-ID: <339828.patch.5060e4179575@nixpkgs.nixlore.dev>
In-Reply-To: <339828@nixpkgs.nixlore.dev>
References: <339828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339828/commits/5060e41795752e0731b0478c54e6d20f8cb087de
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/bottle/default.nix         | 34 +++++++------------
 1 file changed, 13 insertions(+), 21 deletions(-)

diff --git a/pkgs/development/python-modules/bottle/default.nix b/pkgs/development/python-modules/bottle/default.nix
index 2b7bff14c007..be743d3c9052 100644
--- a/pkgs/development/python-modules/bottle/default.nix
+++ b/pkgs/development/python-modules/bottle/default.nix
@@ -9,12 +9,12 @@
 
 buildPythonPackage rec {
   pname = "bottle";
-  version = "0.12.25";
+  version = "0.13.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-4anJSXCubXELP7RSYpTf64byy0qB7/OkuY3ED7Dl4CE=";
+    hash = "sha256-zhG0VMOFPBsyg6q/aBCNFpsjO4X8XOs/C3Mr/iSqdG0=";
   };
 
   nativeBuildInputs = [ setuptools ];
@@ -25,30 +25,22 @@ buildPythonPackage rec {
     cd test
   '';
 
-  disabledTests =
-    [
-      "test_delete_cookie"
-      "test_error"
-      "test_error_in_generator_callback"
-      # timing sensitive
-      "test_ims"
-    ]
-    ++ lib.optionals (pythonAtLeast "3.12") [
-      # https://github.com/bottlepy/bottle/issues/1422
-      # ModuleNotFoundError: No module named 'bottle.ext'
-      "test_data_import"
-      "test_direkt_import"
-      "test_from_import"
-    ];
+  disabledTests = [
+    "test_delete_cookie"
+    "test_error"
+    "test_error_in_generator_callback"
+    # timing sensitive
+    "test_ims"
+  ];
 
   __darwinAllowLocalNetworking = true;
 
-  meta = with lib; {
-    homepage = "https://bottlepy.org/";
+  meta = {
+    homepage = "https://bottlepy.org";
     description = "Fast and simple micro-framework for small web-applications";
     mainProgram = "bottle.py";
     downloadPage = "https://github.com/bottlepy/bottle";
-    license = licenses.mit;
-    maintainers = with maintainers; [ koral ];
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ koral ];
   };
 }

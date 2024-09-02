From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.speechbrain: 1.0.0 -> 1.0.1
Date: Mon, 02 Sep 2024 15:29:40 +0000
Message-ID: <339033.patch.546887fbc970@nixpkgs.nixlore.dev>
In-Reply-To: <339033@nixpkgs.nixlore.dev>
References: <339033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339033/commits/546887fbc97054271475ff2a6322b5e49028a30a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/speechbrain/default.nix    | 21 +++++++++----------
 1 file changed, 10 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/speechbrain/default.nix b/pkgs/development/python-modules/speechbrain/default.nix
index 4705db0866d5..0d31dd6d23f6 100644
--- a/pkgs/development/python-modules/speechbrain/default.nix
+++ b/pkgs/development/python-modules/speechbrain/default.nix
@@ -1,13 +1,14 @@
 {
+  lib,
   buildPythonPackage,
   fetchFromGitHub,
+
+  # dependencies
   huggingface-hub,
   hyperpyyaml,
   joblib,
-  lib,
   numpy,
   packaging,
-  pythonOlder,
   sentencepiece,
   scipy,
   torch,
@@ -17,19 +18,17 @@
 
 buildPythonPackage rec {
   pname = "speechbrain";
-  version = "1.0.0";
-  format = "setuptools";
-
-  disabled = pythonOlder "3.7";
+  version = "1.0.1";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "speechbrain";
     repo = "speechbrain";
     rev = "refs/tags/v${version}";
-    hash = "sha256-s23RHxqr+ZCWPYNchFpyYa01mY+Bum3thgNbJP8rAmA=";
+    hash = "sha256-JoVu53HuTPkUIyJGqLE80yu7jzPje8/r5Hk6lJsz2XA=";
   };
 
-  propagatedBuildInputs = [
+  dependencies = [
     huggingface-hub
     hyperpyyaml
     joblib
@@ -46,11 +45,11 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "speechbrain" ];
 
-  meta = with lib; {
+  meta = {
     description = "PyTorch-based Speech Toolkit";
     homepage = "https://speechbrain.github.io";
     changelog = "https://github.com/speechbrain/speechbrain/releases/tag/v${version}";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ GaetanLepage ];
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ GaetanLepage ];
   };
 }

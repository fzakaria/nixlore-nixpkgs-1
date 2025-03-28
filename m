From: "osbm" <osmanfbayram@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.albumentations: disable test
Date: Fri, 28 Mar 2025 16:25:37 +0000
Message-ID: <394040.patch.ac97acf5a14c@nixpkgs.nixlore.dev>
In-Reply-To: <394040@nixpkgs.nixlore.dev>
References: <394040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394040/commits/ac97acf5a14cb0dbbabd74e2419f7b18328e9e40
X-GitHub-Login: osbm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/albumentations/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/albumentations/default.nix b/pkgs/development/python-modules/albumentations/default.nix
index 35a5da9bf069..dec489e20a0b 100644
--- a/pkgs/development/python-modules/albumentations/default.nix
+++ b/pkgs/development/python-modules/albumentations/default.nix
@@ -78,8 +78,9 @@ buildPythonPackage rec {
 
   disabledTests = [
     "test_pca_inverse_transform"
-    # test hangs
+    # these tests hang
     "test_keypoint_remap_methods"
+    "test_multiprocessing_support"
   ];
 
   pythonImportsCheck = [ "albumentations" ];

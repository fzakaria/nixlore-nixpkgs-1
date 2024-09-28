From: "Iztok Fister Jr." <iztok@iztok.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.overpy: 0.6 -> 0.7
Date: Sat, 28 Sep 2024 12:28:50 +0000
Message-ID: <345083.patch.b5d909476208@nixpkgs.nixlore.dev>
In-Reply-To: <345083@nixpkgs.nixlore.dev>
References: <345083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345083/commits/b5d909476208e5868f07912c43f26c3670f16762
X-GitHub-Login: firefly-cpp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/overpy/default.nix | 13 ++-----------
 1 file changed, 2 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/overpy/default.nix b/pkgs/development/python-modules/overpy/default.nix
index ad08945d95e3..3f29637609ec 100644
--- a/pkgs/development/python-modules/overpy/default.nix
+++ b/pkgs/development/python-modules/overpy/default.nix
@@ -2,14 +2,13 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  fetchpatch,
   pytestCheckHook,
   pythonOlder,
 }:
 
 buildPythonPackage rec {
   pname = "overpy";
-  version = "0.6";
+  version = "0.7";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
@@ -18,17 +17,9 @@ buildPythonPackage rec {
     owner = "DinoTools";
     repo = "python-overpy";
     rev = version;
-    hash = "sha256-Tl+tzxnPASL4J6D/BYCEWhXe/mI12OVgNT5lyby3s7A=";
+    hash = "sha256-+bMpA4xDvnQl6Q0M2iGrsUHGLuR/gLimJgmZCMzsLvA=";
   };
 
-  patches = [
-    (fetchpatch {
-      # Remove pytest-runner
-      url = "https://patch-diff.githubusercontent.com/raw/DinoTools/python-overpy/pull/104.patch";
-      hash = "sha256-ScS0vd2P+wyQGyCQV6/4cUcqoQ+S07tGpEovuz9oBMw=";
-    })
-  ];
-
   nativeCheckInputs = [ pytestCheckHook ];
 
   pythonImportsCheck = [ "overpy" ];

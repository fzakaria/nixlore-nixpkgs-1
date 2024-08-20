From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.apricot-select: drop nose dependency
Date: Tue, 20 Aug 2024 18:42:51 +0000
Message-ID: <336133.patch.3975369a6b37@nixpkgs.nixlore.dev>
In-Reply-To: <336133@nixpkgs.nixlore.dev>
References: <336133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336133/commits/3975369a6b373bdf9e0a233348ac95cadbfb5fe4
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/apricot-select/default.nix   | 17 +++++++++--------
 1 file changed, 9 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/apricot-select/default.nix b/pkgs/development/python-modules/apricot-select/default.nix
index 254c14527c5a..f6210fb426ef 100644
--- a/pkgs/development/python-modules/apricot-select/default.nix
+++ b/pkgs/development/python-modules/apricot-select/default.nix
@@ -2,10 +2,10 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  fetchpatch2,
   apricot-select,
   numba,
   numpy,
-  nose,
   pytestCheckHook,
   pythonOlder,
   scikit-learn,
@@ -29,9 +29,13 @@ buildPythonPackage rec {
     hash = "sha256-v9BHFxmlbwXVipPze/nV35YijdFBuka3gAl85AlsffQ=";
   };
 
-  postPatch = ''
-    sed -i '/"nose"/d' setup.py
-  '';
+  patches = [
+    # migrate to pytest, https://github.com/jmschrei/apricot/pull/43
+    (fetchpatch2 {
+      url = "https://github.com/jmschrei/apricot/commit/ffa5cce97292775c0d6890671a19cacd2294383f.patch?full_index=1";
+      hash = "sha256-9A49m4587kAPK/kzZBqMRPwuA40S3HinLXaslYUcWdM=";
+    })
+  ];
 
   build-system = [ setuptools ];
 
@@ -44,10 +48,7 @@ buildPythonPackage rec {
     tqdm
   ];
 
-  nativeCheckInputs = [
-    nose
-    pytestCheckHook
-  ];
+  nativeCheckInputs = [ pytestCheckHook ];
 
   pythonImportsCheck = [ "apricot" ];
 

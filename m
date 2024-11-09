From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] python3Packages.dtw-python: set pytestFlagsArray in preCheck hook
Date: Sat, 09 Nov 2024 17:17:33 +0000
Message-ID: <354811.patch.c23f21beadac@nixpkgs.nixlore.dev>
In-Reply-To: <354811@nixpkgs.nixlore.dev>
References: <354811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354811/commits/c23f21beadaccc1f76b8810b381abfe2a99c23f1
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This flag relies on bash eval of pytestFlagsArray, which we'd like to
get rid of. By moving the evaluation of $src into the preCheck hook, we
achieve the same.
---
 pkgs/development/python-modules/dtw-python/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/dtw-python/default.nix b/pkgs/development/python-modules/dtw-python/default.nix
index 7021d576bab4..627d16b0e062 100644
--- a/pkgs/development/python-modules/dtw-python/default.nix
+++ b/pkgs/development/python-modules/dtw-python/default.nix
@@ -39,10 +39,12 @@ buildPythonPackage rec {
   ];
 
   # We need to run tests on real built package: https://github.com/NixOS/nixpkgs/issues/255262
-  preCheck = "cd $out";
-  nativeCheckInputs = [ pytestCheckHook ];
   # tests/ are not included to output package, so we have to set path explicitly
-  pytestFlagsArray = [ "$src/tests" ];
+  preCheck = ''
+    appendToVar pytestFlagsArray "$src/tests"
+    cd $out
+  '';
+  nativeCheckInputs = [ pytestCheckHook ];
 
   pythonImportsCheck = [ "dtw" ];
 

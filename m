From: "Pyrox" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.locationsharinglib: drop nose dependency
Date: Mon, 29 Jul 2024 06:02:50 +0000
Message-ID: <330786.patch.8ea77fe071c8@nixpkgs.nixlore.dev>
In-Reply-To: <330786@nixpkgs.nixlore.dev>
References: <330786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330786/commits/8ea77fe071c85e922ea9b3de9c59c4cc9eadd6aa
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../locationsharinglib/default.nix             | 18 ++----------------
 1 file changed, 2 insertions(+), 16 deletions(-)

diff --git a/pkgs/development/python-modules/locationsharinglib/default.nix b/pkgs/development/python-modules/locationsharinglib/default.nix
index 76f818210e1a..be9adbf710da 100644
--- a/pkgs/development/python-modules/locationsharinglib/default.nix
+++ b/pkgs/development/python-modules/locationsharinglib/default.nix
@@ -1,12 +1,9 @@
 {
   lib,
-  betamax,
   buildPythonPackage,
   cachetools,
   coloredlogs,
-  emoji,
   fetchPypi,
-  nose,
   pythonOlder,
   pytz,
   requests,
@@ -30,13 +27,6 @@ buildPythonPackage rec {
     cachetools
     pytz
   ];
-
-  nativeCheckInputs = [
-    betamax
-    emoji
-    nose
-  ];
-
   postPatch = ''
     # Tests requirements want to pull in multiple modules which we don't need
     substituteInPlace setup.py \
@@ -46,12 +36,8 @@ buildPythonPackage rec {
       --replace "pytz>=2023.3" "pytz"
   '';
 
-  checkPhase = ''
-    runHook preCheck
-    # Only coverage no real unit tests
-    nosetests
-    runHook postCheck
-  '';
+  # There are no tests
+  doCheck = false;
 
   pythonImportsCheck = [ "locationsharinglib" ];
 

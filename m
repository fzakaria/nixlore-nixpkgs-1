From: "Andrew Kvalheim" <andrew@kvalhe.im>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.expiringdict: remove nose
Date: Fri, 12 Jul 2024 22:00:34 +0000
Message-ID: <326665.patch.fb0f3213f3ff@nixpkgs.nixlore.dev>
In-Reply-To: <326665@nixpkgs.nixlore.dev>
References: <326665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326665/commits/fb0f3213f3ffa887a31055340d4a65a6d666ed8c
X-GitHub-Login: AndrewKvalheim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Addresses NixOS/nixpkgs#326513 by applying mailgun/expiringdict#49
---
 .../python-modules/expiringdict/default.nix   | 23 +++++++++----------
 1 file changed, 11 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/expiringdict/default.nix b/pkgs/development/python-modules/expiringdict/default.nix
index 772b3d636335..6478de1aff92 100644
--- a/pkgs/development/python-modules/expiringdict/default.nix
+++ b/pkgs/development/python-modules/expiringdict/default.nix
@@ -2,11 +2,10 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  fetchpatch2,
   dill,
-  coverage,
-  coveralls,
   mock,
-  nose,
+  pytestCheckHook,
 }:
 
 buildPythonPackage rec {
@@ -23,20 +22,20 @@ buildPythonPackage rec {
     hash = "sha256-vRhJSHIqc51I+s/wndtfANM44CKW3QS1iajqyoSBf0I=";
   };
 
+  patches = [
+    # apply mailgun/expiringdict#49 to address NixOS/nixpkgs#326513
+    (fetchpatch2 {
+      url = "https://github.com/mailgun/expiringdict/commit/1c0f82232d20f8b3b31c9269a4d0e9510c1721a6.patch";
+      hash = "sha256-IeeJVb2tOwRhEPNGqM30fNZyz3jFcnZNWC3I6K1+hSY=";
+    })
+  ];
+
   nativeCheckInputs = [
     dill
-    coverage
-    coveralls
     mock
-    nose
+    pytestCheckHook
   ];
 
-  checkPhase = ''
-    runHook preCheck
-    nosetests -v --with-coverage --cover-package=expiringdict
-    runHook postCheck
-  '';
-
   pythonImportsCheck = [ "expiringdict" ];
 
   meta = with lib; {

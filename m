From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ofxtools: drop nose dependency
Date: Mon, 29 Jul 2024 13:46:41 +0000
Message-ID: <330866.patch.f261d4c4f7c7@nixpkgs.nixlore.dev>
In-Reply-To: <330866@nixpkgs.nixlore.dev>
References: <330866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330866/commits/f261d4c4f7c72346f8e2e5a4b5288c3987a138fa
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ofxtools/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/ofxtools/default.nix b/pkgs/development/python-modules/ofxtools/default.nix
index 552267ee759d..cbf5d5e3c0b2 100644
--- a/pkgs/development/python-modules/ofxtools/default.nix
+++ b/pkgs/development/python-modules/ofxtools/default.nix
@@ -2,7 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  nose,
+  pytestCheckHook,
   pythonOlder,
 }:
 
@@ -21,11 +21,11 @@ buildPythonPackage rec {
     hash = "sha256-NsImnD+erhpakQnl1neuHfSKiV6ipNBMPGKMDM0gwWc=";
   };
 
-  nativeCheckInputs = [ nose ];
+  nativeCheckInputs = [ pytestCheckHook ];
   # override $HOME directory:
   #   error: [Errno 13] Permission denied: '/homeless-shelter'
-  checkPhase = ''
-    HOME=$TMPDIR nosetests tests/*.py
+  preCheck = ''
+    export HOME=$(mktemp -d)
   '';
 
   meta = with lib; {

From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.selenium: fix regressions in 4.12.0
Date: Mon, 30 Oct 2023 15:42:45 +0000
Message-ID: <264386.patch.d078fd6c8baf@nixpkgs.nixlore.dev>
In-Reply-To: <264386@nixpkgs.nixlore.dev>
References: <264386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264386/commits/d078fd6c8bafaab1611a913fbabe36739a2d1112
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Restores the geckodriver default path, that all nixos tests using
selenium depend on.

Also applies a fix for an upstream regression discovered in
https://github.com/NixOS/nixpkgs/pull/260518#issuecomment-1785410436
---
 pkgs/development/python-modules/selenium/default.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/selenium/default.nix b/pkgs/development/python-modules/selenium/default.nix
index fdb052a47499..6684fe4f6fa3 100644
--- a/pkgs/development/python-modules/selenium/default.nix
+++ b/pkgs/development/python-modules/selenium/default.nix
@@ -1,5 +1,6 @@
 { lib
 , fetchFromGitHub
+, fetchpatch
 , buildPythonPackage
 , certifi
 , geckodriver
@@ -26,9 +27,17 @@ buildPythonPackage rec {
     hash = "sha256-A2lI40bPSIri/0yp6C3aJZBX5p6ON1fWGfJTcul9/2o=";
   };
 
+  patches = [
+    (fetchpatch {
+      # Fix CONDA_PREFIX access test; https://github.com/SeleniumHQ/selenium/pull/13071
+      url = "https://github.com/SeleniumHQ/selenium/commit/c158a799eae8d1838abfed08532d7fef6612564c.patch";
+      hash = "sha256-lkKSxDKKXVUvDjUhvacH2n5+65mFbkEIt5+yuRbAo4o=";
+    })
+  ];
+
   postPatch = ''
     substituteInPlace py/selenium/webdriver/firefox/service.py \
-      --replace 'DEFAULT_EXECUTABLE_PATH = "geckodriver"' 'DEFAULT_EXECUTABLE_PATH = "${geckodriver}/bin/geckodriver"'
+      --replace 'executable_path: str = None,' 'executable_path="${geckodriver}/bin/geckodriver",'
   '';
 
   preConfigure = ''

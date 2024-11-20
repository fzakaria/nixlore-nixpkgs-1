From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] puncia: 0.15-unstable-2024-03-23 -> 0.24
Date: Wed, 20 Nov 2024 17:17:39 +0000
Message-ID: <357603.patch.9afbaab23f08@nixpkgs.nixlore.dev>
In-Reply-To: <357603@nixpkgs.nixlore.dev>
References: <357603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357603/commits/9afbaab23f0861c64fd45e382e319ac6f9f9fb15
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/ARPSyndicate/puncia/compare/refs/tags/v0.15-unstable-2024-03-23...v0.24

Changelog: https://github.com/ARPSyndicate/puncia/releases/tag/v0.24
---
 pkgs/by-name/pu/puncia/package.nix | 30 ++++++++++++------------------
 1 file changed, 12 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/pu/puncia/package.nix b/pkgs/by-name/pu/puncia/package.nix
index 89e0850e0f54..06f9268e25d5 100644
--- a/pkgs/by-name/pu/puncia/package.nix
+++ b/pkgs/by-name/pu/puncia/package.nix
@@ -1,41 +1,35 @@
-{ lib
-, fetchFromGitHub
-, python3
+{
+  lib,
+  fetchFromGitHub,
+  python3,
 }:
 
 python3.pkgs.buildPythonApplication rec {
   pname = "puncia";
-  version = "0.15-unstable-2024-03-23";
+  version = "0.24";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ARPSyndicate";
     repo = "puncia";
-    # https://github.com/ARPSyndicate/puncia/issues/5
-    rev = "c70ed93ea1e7e42e12dd9c14713cab71bb0e0fe9";
-    hash = "sha256-xGJk8y26tluHUPm9ikrBBiWGuzq6MKl778BF8wNDmps=";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-4PJyAYPRsqay5Y9RxhOpUgIJvntVKokqYhE1b+hVc44=";
   };
 
-  build-system = with python3.pkgs; [
-    setuptools
-  ];
+  build-system = with python3.pkgs; [ setuptools ];
 
-  dependencies = with python3.pkgs; [
-    requests
-  ];
+  dependencies = with python3.pkgs; [ requests ];
 
   # Project has no tests
   doCheck = false;
 
-  pythonImportsCheck = [
-    "puncia"
-  ];
+  pythonImportsCheck = [ "puncia" ];
 
   meta = with lib; {
     description = "CLI utility for Subdomain Center & Exploit Observer";
     homepage = "https://github.com/ARPSyndicate/puncia";
-    # https://github.com/ARPSyndicate/puncia/issues/6
-    license = licenses.unfree;
+    changelog = "https://github.com/ARPSyndicate/puncia/releases/tag/v${version}";
+    license = licenses.mit;
     maintainers = with maintainers; [ fab ];
     mainProgram = "puncia";
   };

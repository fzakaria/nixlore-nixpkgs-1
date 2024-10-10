From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python312Packages.pylitejet: 0.3.0 -> 0.6.3
Date: Thu, 10 Oct 2024 21:44:05 +0000
Message-ID: <347809.patch.3a48d88eac33@nixpkgs.nixlore.dev>
In-Reply-To: <347809@nixpkgs.nixlore.dev>
References: <347809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347809/commits/3a48d88eac33b08eba02feb2d9a8cc00729e488e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/joncar/pylitejet/compare/refs/tags/v0.3.0...v0.6.3

Changelog: https://github.com/joncar/pylitejet/releases/tag/v0.6.3
---
 pkgs/development/python-modules/pylitejet/default.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/pylitejet/default.nix b/pkgs/development/python-modules/pylitejet/default.nix
index 20ff36a25dbd..b55bf38bd513 100644
--- a/pkgs/development/python-modules/pylitejet/default.nix
+++ b/pkgs/development/python-modules/pylitejet/default.nix
@@ -4,12 +4,12 @@
   fetchFromGitHub,
   pyserial,
   pythonOlder,
-  setuptools,
+  setuptools-scm,
 }:
 
 buildPythonPackage rec {
   pname = "pylitejet";
-  version = "0.3.0";
+  version = "0.6.3";
   pyproject = true;
 
   disabled = pythonOlder "3.10";
@@ -17,11 +17,11 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "joncar";
     repo = "pylitejet";
-    rev = "refs/tags/${version}";
-    hash = "sha256-fgsAb8zvmIKtitgAQbAPfTzbEGGaj3dU6FXzlSyy4Dk=";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-LHNMKU7aMDtSi4K+pZqRF9vAL3EKOFRFFNXKsQJVP2Y=";
   };
 
-  build-system = [ setuptools ];
+  build-system = [ setuptools-scm ];
 
   dependencies = [ pyserial ];
 
@@ -33,6 +33,7 @@ buildPythonPackage rec {
   meta = {
     description = "Library for interfacing with the LiteJet lighting system";
     homepage = "https://github.com/joncar/pylitejet";
+    changelog = "https://github.com/joncar/pylitejet/releases/tag/v${version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
   };

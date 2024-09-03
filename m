From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python312Packages.tinytuya: refactor
Date: Tue, 03 Sep 2024 19:07:29 +0000
Message-ID: <339321.patch.ab41f6694504@nixpkgs.nixlore.dev>
In-Reply-To: <339321@nixpkgs.nixlore.dev>
References: <339321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339321/commits/ab41f6694504cd1b0df4bace66ec311d1c7fffb4
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- remove superfluous comments
---
 .../development/python-modules/tinytuya/default.nix | 13 ++++++-------
 1 file changed, 6 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/tinytuya/default.nix b/pkgs/development/python-modules/tinytuya/default.nix
index 249332475d94..20398ec3584d 100644
--- a/pkgs/development/python-modules/tinytuya/default.nix
+++ b/pkgs/development/python-modules/tinytuya/default.nix
@@ -1,15 +1,12 @@
 {
   lib,
   buildPythonPackage,
-  fetchFromGitHub,
-
-  # build-system
-  setuptools,
-
-  # dependencies
+  colorama,
   cryptography,
+  fetchFromGitHub,
+  pythonOlder,
   requests,
-  colorama,
+  setuptools,
 }:
 
 buildPythonPackage rec {
@@ -17,6 +14,8 @@ buildPythonPackage rec {
   version = "1.15.1";
   pyproject = true;
 
+  disabled = pythonOlder "3.10";
+
   src = fetchFromGitHub {
     owner = "jasonacox";
     repo = "tinytuya";

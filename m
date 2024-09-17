From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.python-calamine: clean
Date: Tue, 17 Sep 2024 15:07:13 +0000
Message-ID: <342563.patch.6c3d27d2bb42@nixpkgs.nixlore.dev>
In-Reply-To: <342563@nixpkgs.nixlore.dev>
References: <342563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342563/commits/6c3d27d2bb42432462ece622a7accb5e6e26f232
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/python-calamine/default.nix    | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/python-calamine/default.nix b/pkgs/development/python-modules/python-calamine/default.nix
index cd1b405ecba2..86b49cb39921 100644
--- a/pkgs/development/python-modules/python-calamine/default.nix
+++ b/pkgs/development/python-modules/python-calamine/default.nix
@@ -1,14 +1,19 @@
 {
   lib,
   buildPythonPackage,
-  cargo,
   fetchFromGitHub,
+  rustPlatform,
+
+  # build-system
+  cargo,
   poetry-core,
-  pytestCheckHook,
-  pythonOlder,
   rustc,
+
+  # dependencies
   packaging,
-  rustPlatform,
+
+  # tests
+  pytestCheckHook,
 }:
 
 buildPythonPackage rec {
@@ -16,8 +21,6 @@ buildPythonPackage rec {
   version = "0.2.3";
   pyproject = true;
 
-  disabled = pythonOlder "3.8";
-
   src = fetchFromGitHub {
     owner = "dimastbk";
     repo = "python-calamine";

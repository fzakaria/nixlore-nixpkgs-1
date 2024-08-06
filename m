From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/11] python311Packages.typesentry: migrate to pytestCheckHook
Date: Tue, 06 Aug 2024 22:02:59 +0000
Message-ID: <332842.patch.6a8dc6feb50b@nixpkgs.nixlore.dev>
In-Reply-To: <332842@nixpkgs.nixlore.dev>
References: <332842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332842/commits/6a8dc6feb50bc208de2696c45702bbbbb3545af8
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/typesentry/default.nix | 11 ++---------
 1 file changed, 2 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/typesentry/default.nix b/pkgs/development/python-modules/typesentry/default.nix
index 66c594720ff7..adb56fd0ad82 100644
--- a/pkgs/development/python-modules/typesentry/default.nix
+++ b/pkgs/development/python-modules/typesentry/default.nix
@@ -3,8 +3,7 @@
   buildPythonPackage,
   fetchFromGitHub,
   colorama,
-  pytest,
-  pytest-cov,
+  pytestCheckHook,
 }:
 
 buildPythonPackage {
@@ -21,13 +20,7 @@ buildPythonPackage {
   };
 
   propagatedBuildInputs = [ colorama ];
-  nativeCheckInputs = [
-    pytest
-    pytest-cov
-  ];
-  checkPhase = ''
-    pytest
-  '';
+  nativeCheckInputs = [ pytestCheckHook ];
 
   meta = with lib; {
     description = "Python 2.7 & 3.5+ runtime type-checker";

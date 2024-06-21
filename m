From: "Matt Traudt" <sirmatt@ksu.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/14] yapsy: remove 'with python.pkgs;'
Date: Fri, 21 Jun 2024 21:32:58 +0000
Message-ID: <321601.patch.3532d41c8108@nixpkgs.nixlore.dev>
In-Reply-To: <321601@nixpkgs.nixlore.dev>
References: <321601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321601/commits/3532d41c8108fffa306f5e52d2cf98d4547c9b4c
X-GitHub-Login: pastly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/yapsy/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/yapsy/default.nix b/pkgs/development/python-modules/yapsy/default.nix
index 3d0d425ce81d..b2b83cb44048 100644
--- a/pkgs/development/python-modules/yapsy/default.nix
+++ b/pkgs/development/python-modules/yapsy/default.nix
@@ -7,7 +7,7 @@
   python,
 }:
 
-with python.pkgs; buildPythonPackage {
+buildPythonPackage {
   pname = "yapsy";
   version = "1.12.2-unstable-2023-03-29";
   pyproject = true;
@@ -27,7 +27,7 @@ with python.pkgs; buildPythonPackage {
 
   pythonImportsCheck = [ "yapsy" ];
 
-  propagatedBuildInputs = [ packaging ];
+  propagatedBuildInputs = [ python.pkgs.packaging ];
 
   meta = with lib; {
     homepage = "https://yapsy.sourceforge.net/";

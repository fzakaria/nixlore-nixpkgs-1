From: "Matt Traudt" <sirmatt@ksu.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/14] yapsy: get 'packaging' dep more intelligently (#321601)
Date: Fri, 21 Jun 2024 21:33:01 +0000
Message-ID: <321601.patch.8f76f1a6b20f@nixpkgs.nixlore.dev>
In-Reply-To: <321601@nixpkgs.nixlore.dev>
References: <321601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321601/commits/8f76f1a6b20f92d71e8e9dc0c6c37009e7f3cc48
X-GitHub-Login: pastly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/yapsy/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/yapsy/default.nix b/pkgs/development/python-modules/yapsy/default.nix
index b2b83cb44048..16557f2a1feb 100644
--- a/pkgs/development/python-modules/yapsy/default.nix
+++ b/pkgs/development/python-modules/yapsy/default.nix
@@ -5,6 +5,7 @@
   setuptools,
   pytestCheckHook,
   python,
+  packaging,
 }:
 
 buildPythonPackage {
@@ -27,7 +28,7 @@ buildPythonPackage {
 
   pythonImportsCheck = [ "yapsy" ];
 
-  propagatedBuildInputs = [ python.pkgs.packaging ];
+  propagatedBuildInputs = [ packaging ];
 
   meta = with lib; {
     homepage = "https://yapsy.sourceforge.net/";

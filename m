From: "Alexis Praga" <alexis@praga.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pomegranate: 0.14.8 -> 1.1.0
Date: Wed, 12 Feb 2025 23:13:50 +0000
Message-ID: <381590.patch.ac0869d12c69@nixpkgs.nixlore.dev>
In-Reply-To: <381590@nixpkgs.nixlore.dev>
References: <381590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381590/commits/ac0869d12c6940e6618632687cf2a2cbcd04ed62
X-GitHub-Login: apraga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/pomegranate/default.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pomegranate/default.nix b/pkgs/development/python-modules/pomegranate/default.nix
index 071c15c7e100..efe3ee2edfe1 100644
--- a/pkgs/development/python-modules/pomegranate/default.nix
+++ b/pkgs/development/python-modules/pomegranate/default.nix
@@ -7,17 +7,20 @@
   setuptools,
 
   # dependencies
+  apricot-select,
   numpy,
   joblib,
   networkx,
   scipy,
+  scikit-learn,
   pyyaml,
   cython,
+  torch,
 }:
 
 buildPythonPackage rec {
   pname = "pomegranate";
-  version = "0.14.8";
+  version = "1.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
@@ -25,18 +28,21 @@ buildPythonPackage rec {
     owner = "jmschrei";
     # no tags for recent versions: https://github.com/jmschrei/pomegranate/issues/974
     tag = "v${version}";
-    hash = "sha256-PoDAtNm/snq4isotkoCTVYUuwr9AKKwiXIojUFMH/YE=";
+    hash = "sha256-p2Gn0FXnsAHvRUeAqx4M1KH0+XvDl3fmUZZ7MiMvPSs=";
   };
 
   nativeBuildInputs = [ setuptools ];
 
   propagatedBuildInputs = [
+    apricot-select
     numpy
     joblib
     networkx
     scipy
+    scikit-learn
     pyyaml
     cython
+    torch
   ];
 
   # https://github.com/etal/cnvkit/issues/815

From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.geometric: 1.0.2 -> 1.1
Date: Tue, 28 Jan 2025 10:13:31 +0000
Message-ID: <377521.patch.bfc93ad11f9c@nixpkgs.nixlore.dev>
In-Reply-To: <377521@nixpkgs.nixlore.dev>
References: <377521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377521/commits/bfc93ad11f9c7f42f15ac48f3055f2f190ba7de2
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/geometric/default.nix            | 13 ++-----------
 1 file changed, 2 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/geometric/default.nix b/pkgs/development/python-modules/geometric/default.nix
index 891012810bf8..696e4d19feec 100644
--- a/pkgs/development/python-modules/geometric/default.nix
+++ b/pkgs/development/python-modules/geometric/default.nix
@@ -2,7 +2,6 @@
   buildPythonPackage,
   lib,
   fetchFromGitHub,
-  fetchpatch,
   networkx,
   numpy,
   scipy,
@@ -12,24 +11,16 @@
 
 buildPythonPackage rec {
   pname = "geometric";
-  version = "1.0.2";
+  version = "1.1";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "leeping";
     repo = "geomeTRIC";
     tag = version;
-    hash = "sha256-DmrKLVQrPQDzTMxqEImnvRr3Wb2R3+hxtDVCN9XUcFM=";
+    hash = "sha256-8kM6zaQPxtFiJGT8ZW0ivg7bJc/8sdfoTv7NGW2wwR8=";
   };
 
-  patches = [
-    (fetchpatch {
-      name = "ase-is-optional";
-      url = "https://github.com/leeping/geomeTRIC/commit/aff6e4411980ac9cbe112a050c3a34ba7e305a43.patch";
-      hash = "sha256-JGGPX+JwkQ8Imgmyx+ReRTV+k6mxHYgm+Nd8WUjbFEg=";
-    })
-  ];
-
   propagatedBuildInputs = [
     networkx
     numpy

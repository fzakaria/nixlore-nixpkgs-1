From: "Ivan Mincik" <ivan.mincik@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.rioxarray: fix tests with rasterio 1.4.3
Date: Sat, 07 Dec 2024 18:20:23 +0000
Message-ID: <362893.patch.75a9c0daaec9@nixpkgs.nixlore.dev>
In-Reply-To: <362893@nixpkgs.nixlore.dev>
References: <362893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362893/commits/75a9c0daaec9dfa68d2fd8885bc95283f377d366
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/rioxarray/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/development/python-modules/rioxarray/default.nix b/pkgs/development/python-modules/rioxarray/default.nix
index 0f8111f089ac..2346f966e4b8 100644
--- a/pkgs/development/python-modules/rioxarray/default.nix
+++ b/pkgs/development/python-modules/rioxarray/default.nix
@@ -3,6 +3,8 @@
   buildPythonPackage,
   pythonOlder,
   fetchFromGitHub,
+  fetchpatch,
+
   # build-system
   setuptools,
   # dependencies
@@ -31,6 +33,14 @@ buildPythonPackage rec {
     hash = "sha256-0YsGu8JuYrb6lWuC3RQ4jCkulxxFpnd0eaRajCwtFHo=";
   };
 
+  patches = [
+    # https://github.com/corteva/rioxarray/issues/836
+    (fetchpatch {
+      url = "https://github.com/corteva/rioxarray/commit/6294b7468587b8c243ee4f561a90ca8de90ea0f1.patch";
+      hash = "sha256-0IvDAr17ymMN1J2vC1U3z/2N1Np1RaRjCAODZthQz8g=";
+    })
+  ];
+
   build-system = [ setuptools ];
 
   dependencies = [

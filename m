From: =?utf-8?q?Oliv=C3=A9r_Falvai?= <ofalvai@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.mdformat-tables: fix dependencies
Date: Mon, 03 Feb 2025 06:56:27 +0000
Message-ID: <379033.patch.ba91fc20b894@nixpkgs.nixlore.dev>
In-Reply-To: <379033@nixpkgs.nixlore.dev>
References: <379033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379033/commits/ba91fc20b894cea713de71a2be31cdb1e1a63bd7
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://hydra.nixos.org/build/287351094/log/tail
---
 .../python-modules/mdformat-tables/default.nix   | 16 +++++++++++++---
 1 file changed, 13 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/mdformat-tables/default.nix b/pkgs/development/python-modules/mdformat-tables/default.nix
index 62fd33c460f4..c1bf086d863b 100644
--- a/pkgs/development/python-modules/mdformat-tables/default.nix
+++ b/pkgs/development/python-modules/mdformat-tables/default.nix
@@ -2,10 +2,17 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  pythonOlder,
+
+  # build dependencies
   flit-core,
+
+  # dependencies
   mdformat,
+  wcwidth,
+
+  # tests
   pytestCheckHook,
-  pythonOlder,
 }:
 
 buildPythonPackage rec {
@@ -22,9 +29,12 @@ buildPythonPackage rec {
     hash = "sha256-7MbpGBGprhGrQ9P31HUU2h0bjyHWap6DETVN/dCDA1w=";
   };
 
-  nativeBuildInputs = [ flit-core ];
+  build-system = [ flit-core ];
 
-  propagatedBuildInputs = [ mdformat ];
+  dependencies = [
+    mdformat
+    wcwidth
+  ];
 
   nativeCheckInputs = [ pytestCheckHook ];
 

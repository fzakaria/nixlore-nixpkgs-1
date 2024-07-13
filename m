From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.pysilero-vad: 1.0.0 -> 2.0.0
Date: Sat, 13 Jul 2024 13:31:54 +0000
Message-ID: <326823.patch.5b71e54faa32@nixpkgs.nixlore.dev>
In-Reply-To: <326823@nixpkgs.nixlore.dev>
References: <326823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326823/commits/5b71e54faa32073df9c958264f80498e92ed20f0
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/rhasspy/pysilero-vad/blob/v2.0.0/CHANGELOG.md
---
 .../python-modules/pysilero-vad/default.nix          | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/pysilero-vad/default.nix b/pkgs/development/python-modules/pysilero-vad/default.nix
index 7d2b44a61ec2..bee85a4b2bc3 100644
--- a/pkgs/development/python-modules/pysilero-vad/default.nix
+++ b/pkgs/development/python-modules/pysilero-vad/default.nix
@@ -17,23 +17,21 @@
 
 buildPythonPackage rec {
   pname = "pysilero-vad";
-  version = "1.0.0";
+  version = "2.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "rhasspy";
     repo = "pysilero-vad";
-    rev = "fc1e3f74e6282249c1fd67ab0f65832ad1ce9cc5";
-    hash = "sha256-5jS2xZEtvzXO/ffZzseTTUHfE528W9FvKB0AKG6T62k=";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-p0pPhQo/raZhlHettmoc7FwnlZH9n2NI4tYHvikJ8i4=";
   };
 
-  nativeBuildInputs = [
-    setuptools
-  ];
+  build-system = [ setuptools ];
 
   pythonRelaxDeps = [ "numpy" ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     numpy
     onnxruntime
   ];

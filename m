From: "Radik Islamov" <vizid1337@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.spylls: 0.1.5 -> 0.1.7
Date: Tue, 12 Mar 2024 17:30:21 +0000
Message-ID: <295371.patch.8ef04d05a005@nixpkgs.nixlore.dev>
In-Reply-To: <295371@nixpkgs.nixlore.dev>
References: <295371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295371/commits/8ef04d05a005aebc941b260c0083da204443b25b
X-GitHub-Login: ViZiD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/spylls/default.nix           | 17 ++---------------
 1 file changed, 2 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/python-modules/spylls/default.nix b/pkgs/development/python-modules/spylls/default.nix
index a387a35cde5a..99f2a8031ead 100644
--- a/pkgs/development/python-modules/spylls/default.nix
+++ b/pkgs/development/python-modules/spylls/default.nix
@@ -4,23 +4,19 @@
 
 , pythonOlder
 
-, pythonRelaxDepsHook
-
 , poetry-core
-
-, pytest
 }:
 
 buildPythonPackage rec {
   pname = "spylls";
-  version = "0.1.5";
+  version = "0.1.7";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-WjCIfbNE6MoRgPVQoRhEhQIAY6+TQZZ34v4ccTVT580=";
+    hash = "sha256-cEWJLcvTJNNoX2nFp2AGPnj7g5kTckzhgHfPCgyT8iA=";
   };
 
   postPatch = ''
@@ -33,15 +29,6 @@ buildPythonPackage rec {
     poetry-core
   ];
 
-  nativeBuildInputs = [
-    pytest # hack for fix error: `pytest not installed`
-    pythonRelaxDepsHook
-  ];
-
-  pythonRelaxDeps = [
-    "pytest"
-  ];
-
   # no unit tests in source distribution...
   doCheck = false;
 

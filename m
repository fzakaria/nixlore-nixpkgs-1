From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.ha-ffmpeg: 3.2.0 -> 3.2.1
Date: Sat, 19 Oct 2024 17:25:16 +0000
Message-ID: <349822.patch.a3af944d24a9@nixpkgs.nixlore.dev>
In-Reply-To: <349822@nixpkgs.nixlore.dev>
References: <349822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349822/commits/a3af944d24a9b714e187f3d70cbd391bfa9ae687
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/home-assistant-libs/ha-ffmpeg/releases/tag/3.2.1
---
 .../python-modules/ha-ffmpeg/default.nix         | 16 +++++++++-------
 1 file changed, 9 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/ha-ffmpeg/default.nix b/pkgs/development/python-modules/ha-ffmpeg/default.nix
index 991eaf9f602b..e8d1537b58ba 100644
--- a/pkgs/development/python-modules/ha-ffmpeg/default.nix
+++ b/pkgs/development/python-modules/ha-ffmpeg/default.nix
@@ -1,7 +1,7 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
+  fetchFromGitHub,
   pythonOlder,
   async-timeout,
   setuptools,
@@ -9,19 +9,21 @@
 
 buildPythonPackage rec {
   pname = "ha-ffmpeg";
-  version = "3.2.0";
+  version = "3.2.1";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-FW8WlrhVL+ryupHAKii8fKBku/6uxdw1uLCKUszkP50=";
+  src = fetchFromGitHub {
+    owner = "home-assistant-libs";
+    repo = "ha-ffmpeg";
+    rev = "refs/tags/${version}";
+    hash = "sha256-Yu23kRChPbq/9sKvu9uY4qtKXX7CVNagZX9Z6ZzDqcw=";
   };
 
-  nativeBuildInputs = [ setuptools ];
+  build-system = [ setuptools ];
 
-  propagatedBuildInputs = [ async-timeout ];
+  dependencies = [ async-timeout ];
 
   # only manual tests
   doCheck = false;

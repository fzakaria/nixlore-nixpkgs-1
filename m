From: "Iztok Fister Jr" <iztok@iztok.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.niaarm: 0.3.3 -> 0.3.5
Date: Mon, 06 Nov 2023 20:18:58 +0000
Message-ID: <265920.patch.4479ac2507cd@nixpkgs.nixlore.dev>
In-Reply-To: <265920@nixpkgs.nixlore.dev>
References: <265920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265920/commits/4479ac2507cdfb2e55900ae213c14973c8e488ce
X-GitHub-Login: firefly-cpp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/niaarm/default.nix           | 17 +++++++++++++++--
 1 file changed, 15 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/niaarm/default.nix b/pkgs/development/python-modules/niaarm/default.nix
index 90d063a5114b..fc82753f8dd2 100644
--- a/pkgs/development/python-modules/niaarm/default.nix
+++ b/pkgs/development/python-modules/niaarm/default.nix
@@ -3,15 +3,18 @@
 , fetchFromGitHub
 , niapy
 , nltk
+, numpy
 , pandas
 , poetry-core
 , pytestCheckHook
+, pythonRelaxDepsHook
 , pythonOlder
+, tomli
 }:
 
 buildPythonPackage rec {
   pname = "niaarm";
-  version = "0.3.3";
+  version = "0.3.5";
   format = "pyproject";
 
   disabled = pythonOlder "3.7";
@@ -20,10 +23,19 @@ buildPythonPackage rec {
     owner = "firefly-cpp";
     repo = "NiaARM";
     rev = "refs/tags/${version}";
-    hash = "sha256-kWOJfADqtC8YdZUlifKeiaS2a2cgcsMgCf0IHJt4NKY=";
+    hash = "sha256-E5G1uVDSErqwxTBNQ7qselemW9A3W8sr3ExPEh+1les=";
   };
 
+   pythonRelaxDeps = [
+    "nltk"
+    "niapy"
+    "numpy"
+    "pandas"
+    "tomli"
+  ];
+
   nativeBuildInputs = [
+    pythonRelaxDepsHook
     poetry-core
   ];
 
@@ -31,6 +43,7 @@ buildPythonPackage rec {
     niapy
     nltk
     pandas
+    tomli
   ];
 
   disabledTests = [

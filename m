From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.watermark: add optional-dependencies
Date: Mon, 27 Nov 2023 09:46:23 +0000
Message-ID: <270387.patch.eeb6a017a9e6@nixpkgs.nixlore.dev>
In-Reply-To: <270387@nixpkgs.nixlore.dev>
References: <270387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270387/commits/eeb6a017a9e61a153fa2c6ba4b928bc0dea4f894
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/watermark/default.nix      | 21 +++++++++++++++----
 1 file changed, 17 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/watermark/default.nix b/pkgs/development/python-modules/watermark/default.nix
index 29b600624e87..6e9e169ace5e 100644
--- a/pkgs/development/python-modules/watermark/default.nix
+++ b/pkgs/development/python-modules/watermark/default.nix
@@ -1,35 +1,47 @@
 { lib
-, fetchFromGitHub
 , buildPythonPackage
+, fetchFromGitHub
 , importlib-metadata
 , ipython
+, py3nvml
 , pytestCheckHook
 , pythonOlder
+, setuptools
 }:
 
 buildPythonPackage rec {
   pname = "watermark";
   version = "2.4.0";
-  format = "setuptools";
+  pyproject = true;
 
   disabled = pythonOlder "3.7";
 
   src = fetchFromGitHub {
     owner = "rasbt";
-    repo = pname;
+    repo = "watermark";
     rev = "refs/tags/v${version}";
     hash = "sha256-4/1Y7cdh1tF33jgPrqdxCGPcRnnxx+Wf8lyztF54Ck0=";
   };
 
+  nativeBuildInputs = [
+    setuptools
+  ];
+
   propagatedBuildInputs = [
     ipython
   ] ++ lib.optionals (pythonOlder "3.8") [
     importlib-metadata
   ];
 
+  passthru.optional-dependencies = {
+    gpu = [
+      py3nvml
+    ];
+  };
+
   nativeCheckInputs =  [
     pytestCheckHook
-  ];
+  ] ++ lib.flatten (builtins.attrValues passthru.optional-dependencies);
 
   pythonImportsCheck = [
     "watermark"
@@ -38,6 +50,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "IPython extension for printing date and timestamps, version numbers, and hardware information";
     homepage = "https://github.com/rasbt/watermark";
+    changelog = "https://github.com/rasbt/watermark/releases/tag/v${version}";
     license = licenses.bsd3;
     maintainers = with maintainers; [ nphilou ];
   };

From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] maigret: refactor
Date: Wed, 22 May 2024 10:44:20 +0000
Message-ID: <313642.patch.0bea50c7fd8f@nixpkgs.nixlore.dev>
In-Reply-To: <313642@nixpkgs.nixlore.dev>
References: <313642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313642/commits/0bea50c7fd8f282b0788508cf4e79c918623cbdf
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/maigret/default.nix | 17 ++++++++++++-----
 1 file changed, 12 insertions(+), 5 deletions(-)

diff --git a/pkgs/tools/security/maigret/default.nix b/pkgs/tools/security/maigret/default.nix
index cdbf6df4dd0f..4ed5a11eb8bc 100644
--- a/pkgs/tools/security/maigret/default.nix
+++ b/pkgs/tools/security/maigret/default.nix
@@ -8,11 +8,11 @@
 python3.pkgs.buildPythonApplication rec {
   pname = "maigret";
   version = "0.4.4";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "soxoj";
-    repo = pname;
+    repo = "maigret";
     rev = "refs/tags/v${version}";
     hash = "sha256-Z8SnA7Z5+oKW0AOaNf+c/zR30lrPFmXaxxKkbnDXNNs=";
   };
@@ -26,8 +26,11 @@ python3.pkgs.buildPythonApplication rec {
     })
   ];
 
+  build-system = with python3.pkgs; [
+    setuptools
+  ];
 
-  propagatedBuildInputs = with python3.pkgs; [
+  dependencies = with python3.pkgs; [
     aiodns
     aiohttp
     aiohttp-socks
@@ -77,7 +80,10 @@ python3.pkgs.buildPythonApplication rec {
   ];
 
   pythonRelaxDeps = true;
-  pythonRemoveDeps = [ "future-annotations" ];
+
+  pythonRemoveDeps = [
+    "future-annotations"
+  ];
 
   pytestFlagsArray = [
     # DeprecationWarning: There is no current event loop
@@ -105,7 +111,8 @@ python3.pkgs.buildPythonApplication rec {
   meta = with lib; {
     description = "Tool to collect details about an username";
     homepage = "https://maigret.readthedocs.io";
-    license = with licenses; [ mit ];
+    changelog = "https://github.com/soxoj/maigret/releases/tag/v${version}";
+    license = licenses.mit;
     maintainers = with maintainers; [ fab ];
   };
 }

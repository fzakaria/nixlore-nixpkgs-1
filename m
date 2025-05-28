From: "bemyak" <git@bemyak.net>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_gramps:_5.2.4_=E2=86=92_6.0.1?=
Date: Wed, 28 May 2025 09:13:09 +0000
Message-ID: <411683.patch.503b48575359@nixpkgs.nixlore.dev>
In-Reply-To: <411683@nixpkgs.nixlore.dev>
References: <411683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411683/commits/503b4857535936f1075d370cc2319ddf848ec7d3
X-GitHub-Login: bemyak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/gramps/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gr/gramps/package.nix b/pkgs/by-name/gr/gramps/package.nix
index 7972d9ec2ae3..68c1ed5a7183 100644
--- a/pkgs/by-name/gr/gramps/package.nix
+++ b/pkgs/by-name/gr/gramps/package.nix
@@ -26,17 +26,17 @@ let
   inherit (python3Packages) buildPythonApplication pythonOlder;
 in
 buildPythonApplication rec {
-  version = "5.2.4";
+  version = "6.0.1";
   pname = "gramps";
   pyproject = true;
 
-  disabled = pythonOlder "3.8";
+  disabled = pythonOlder "3.9";
 
   src = fetchFromGitHub {
     owner = "gramps-project";
     repo = "gramps";
     tag = "v${version}";
-    hash = "sha256-Jue5V4pzfd1MaZwEhkGam+MhNjaisio7byMBPgGmiFg=";
+    hash = "sha256-EKiC7zFIAXwKXun8jixanVmBI5XyQlxBcN5rxbqdq9k=";
   };
 
   patches = [
@@ -85,6 +85,7 @@ buildPythonApplication rec {
 
   propagatedBuildInputs = with python3Packages; [
     berkeleydb
+    orjson
     pyicu
     pygobject3
     pycairo

From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] snallygaster: refactor
Date: Sat, 16 Nov 2024 09:00:00 +0000
Message-ID: <356411.patch.7d1c2dc11f02@nixpkgs.nixlore.dev>
In-Reply-To: <356411@nixpkgs.nixlore.dev>
References: <356411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356411/commits/7d1c2dc11f02b96d21756c94f291176918f61757
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sn/snallygaster/package.nix | 26 +++++++++++++-----------
 1 file changed, 14 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/sn/snallygaster/package.nix b/pkgs/by-name/sn/snallygaster/package.nix
index 3d1712500ed7..d3c6daa2f7cb 100644
--- a/pkgs/by-name/sn/snallygaster/package.nix
+++ b/pkgs/by-name/sn/snallygaster/package.nix
@@ -1,28 +1,30 @@
-{ lib
-, python3Packages
-, fetchFromGitHub
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
 }:
 
 python3Packages.buildPythonApplication rec {
   pname = "snallygaster";
   version = "0.0.13";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "hannob";
-    repo = pname;
-    rev = "v${version}";
-    sha256 = "sha256-d94Z/vLOcOa9N8WIgCkiZAciNUzdI4qbGXQOc8KNDEE=";
+    repo = "snallygaster";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-d94Z/vLOcOa9N8WIgCkiZAciNUzdI4qbGXQOc8KNDEE=";
   };
 
-  propagatedBuildInputs = with python3Packages; [
-    urllib3
+  build-system = with python3Packages; [ setuptools ];
+
+  dependencies = with python3Packages; [
     beautifulsoup4
     dnspython
+    urllib3
   ];
 
-  nativeCheckInputs = with python3Packages; [
-    pytestCheckHook
-  ];
+  nativeCheckInputs = with python3Packages; [ pytestCheckHook ];
 
   pytestFlagsArray = [
     # we are not interested in linting the project
@@ -31,9 +33,9 @@ python3Packages.buildPythonApplication rec {
 
   meta = with lib; {
     description = "Tool to scan for secret files on HTTP servers";
-    mainProgram = "snallygaster";
     homepage = "https://github.com/hannob/snallygaster";
     license = licenses.cc0;
     maintainers = [ ];
+    mainProgram = "snallygaster";
   };
 }

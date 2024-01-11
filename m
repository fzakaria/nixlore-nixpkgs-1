From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python311Packages.yark: refactor
Date: Thu, 11 Jan 2024 12:31:10 +0000
Message-ID: <280272.patch.f60e8bcfaff8@nixpkgs.nixlore.dev>
In-Reply-To: <280272@nixpkgs.nixlore.dev>
References: <280272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280272/commits/f60e8bcfaff8c41b7fbfba3f42b7363c1178f10b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/yark/default.nix           | 20 ++++++++++---------
 1 file changed, 11 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/yark/default.nix b/pkgs/development/python-modules/yark/default.nix
index e14c278e01c4..83e1b909793e 100644
--- a/pkgs/development/python-modules/yark/default.nix
+++ b/pkgs/development/python-modules/yark/default.nix
@@ -1,21 +1,23 @@
 { lib
 , buildPythonPackage
-, fetchPypi
-, poetry-core
-, pythonRelaxDepsHook
 , click
 , colorama
+, fetchPypi
 , flask
+, poetry-core
+, progress
+, pythonOlder
+, pythonRelaxDepsHook
 , requests
 , yt-dlp
-, progress
 }:
 
 buildPythonPackage rec {
   pname = "yark";
   version = "1.2.10";
+  pyproject = true;
 
-  format = "pyproject";
+  disabled = pythonOlder "3.9";
 
   src = fetchPypi {
     inherit pname version;
@@ -40,8 +42,7 @@ buildPythonPackage rec {
     yt-dlp
   ];
 
-  # There aren't any unit tests. If test discovery runs, it will crash, halting the build.
-  # When upstream adds unit tests, please configure them here. Thanks! ~ C.
+  # Module has no tests
   doCheck = false;
 
   pythonImportsCheck = [
@@ -49,9 +50,10 @@ buildPythonPackage rec {
   ];
 
   meta = with lib; {
-    description = "YouTube archiving made simple";
+    description = "Module for YouTube archiving";
     homepage = "https://github.com/Owez/yark";
+    changelog = "https://github.com/Owez/yark/releases/tag/v${version}";
     license = licenses.mit;
-    maintainers = [ ];
+    maintainers = with maintainers; [ ];
   };
 }

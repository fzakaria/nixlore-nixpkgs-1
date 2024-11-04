From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] apachetomcatscanner: add missing dependencies
Date: Mon, 04 Nov 2024 09:47:39 +0000
Message-ID: <353617.patch.0a0e61b07353@nixpkgs.nixlore.dev>
In-Reply-To: <353617@nixpkgs.nixlore.dev>
References: <353617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353617/commits/0a0e61b073536683e611506ceec0230f526efd15
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- relax requests and urllib3
---
 .../security/apachetomcatscanner/default.nix  | 19 ++++++++++++-------
 1 file changed, 12 insertions(+), 7 deletions(-)

diff --git a/pkgs/tools/security/apachetomcatscanner/default.nix b/pkgs/tools/security/apachetomcatscanner/default.nix
index ea0cdd2db5ab..31e5546fd02b 100644
--- a/pkgs/tools/security/apachetomcatscanner/default.nix
+++ b/pkgs/tools/security/apachetomcatscanner/default.nix
@@ -1,6 +1,7 @@
-{ lib
-, python3
-, fetchFromGitHub
+{
+  lib,
+  fetchFromGitHub,
+  python3,
 }:
 
 python3.pkgs.buildPythonApplication rec {
@@ -21,27 +22,31 @@ python3.pkgs.buildPythonApplication rec {
     sed -i '/apachetomcatscanner=apachetomcatscanner\.__main__:main/d' setup.py
   '';
 
+  pythonRelaxDeps = [
+    "requests"
+    "urllib3"
+  ];
+
   build-system = with python3.pkgs; [ setuptools ];
 
   propagatedBuildInputs = with python3.pkgs; [
     requests
     sectools
+    urllib3
     xlsxwriter
   ];
 
   # Project has no test
   doCheck = false;
 
-  pythonImportsCheck = [
-    "apachetomcatscanner"
-  ];
+  pythonImportsCheck = [ "apachetomcatscanner" ];
 
   meta = with lib; {
     description = "Tool to scan for Apache Tomcat server vulnerabilities";
-    mainProgram = "ApacheTomcatScanner";
     homepage = "https://github.com/p0dalirius/ApacheTomcatScanner";
     changelog = "https://github.com/p0dalirius/ApacheTomcatScanner/releases/tag/${version}";
     license = licenses.gpl2Only;
     maintainers = with maintainers; [ fab ];
+    mainProgram = "ApacheTomcatScanner";
   };
 }

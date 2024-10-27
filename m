From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] baboossh: refactor
Date: Sun, 27 Oct 2024 08:12:36 +0000
Message-ID: <351593.patch.8e5287e43649@nixpkgs.nixlore.dev>
In-Reply-To: <351593@nixpkgs.nixlore.dev>
References: <351593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351593/commits/8e5287e4364993c11a766e5784c56ebf1e5c3a57
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/baboossh/default.nix | 21 +++++++++++----------
 1 file changed, 11 insertions(+), 10 deletions(-)

diff --git a/pkgs/tools/security/baboossh/default.nix b/pkgs/tools/security/baboossh/default.nix
index 66712eb99b2c..1cec997ff3af 100644
--- a/pkgs/tools/security/baboossh/default.nix
+++ b/pkgs/tools/security/baboossh/default.nix
@@ -1,12 +1,13 @@
-{ lib
-, python3
-, fetchFromGitHub
+{
+  lib,
+  fetchFromGitHub,
+  python3,
 }:
 
 python3.pkgs.buildPythonApplication rec {
   pname = "baboossh";
   version = "1.2.1";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "cybiere";
@@ -15,26 +16,26 @@ python3.pkgs.buildPythonApplication rec {
     hash = "sha256-E/a6dL6BpQ6D8v010d8/qav/fkxpCYNvSvoPAZsm0Hk=";
   };
 
-  propagatedBuildInputs = with python3.pkgs; [
+  build-system = with python3.pkgs; [ setuptools ];
+
+  dependencies = with python3.pkgs; [
     cmd2
-    tabulate
     paramiko
     python-libnmap
+    tabulate
   ];
 
   # No tests available
   doCheck = false;
 
-  pythonImportsCheck = [
-    "baboossh"
-  ];
+  pythonImportsCheck = [ "baboossh" ];
 
   meta = with lib; {
     description = "Tool to do SSH spreading";
     homepage = "https://github.com/cybiere/baboossh";
     changelog = "https://github.com/cybiere/baboossh/releases/tag/v${version}";
     license = licenses.gpl3Only;
-    mainProgram = "baboossh";
     maintainers = with maintainers; [ fab ];
+    mainProgram = "baboossh";
   };
 }

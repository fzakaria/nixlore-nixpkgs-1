From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] faraday-cli: refactor
Date: Sat, 11 Jan 2025 05:28:20 +0000
Message-ID: <372844.patch.4c7d08cffb9d@nixpkgs.nixlore.dev>
In-Reply-To: <372844@nixpkgs.nixlore.dev>
References: <372844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372844/commits/4c7d08cffb9d9486af4422798d45c83470293215
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/faraday-cli/package.nix | 14 +++++---------
 1 file changed, 5 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/fa/faraday-cli/package.nix b/pkgs/by-name/fa/faraday-cli/package.nix
index 29aff787205a..f522e9877480 100644
--- a/pkgs/by-name/fa/faraday-cli/package.nix
+++ b/pkgs/by-name/fa/faraday-cli/package.nix
@@ -16,11 +16,9 @@ python3.pkgs.buildPythonApplication rec {
     hash = "sha256-TZABx76ap4mzZ99Xd8chkwBsGmT9qJWAeMaubUwGiRw=";
   };
 
-  nativeBuildInputs = with python3.pkgs; [
-    setuptools
-  ];
+  build-system = with python3.pkgs; [ setuptools ];
 
-  propagatedBuildInputs = with python3.pkgs; [
+  dependencies = with python3.pkgs; [
     arrow
     click
     cmd2
@@ -42,16 +40,14 @@ python3.pkgs.buildPythonApplication rec {
   # Tests requires credentials
   doCheck = false;
 
-  pythonImportsCheck = [
-    "faraday_cli"
-  ];
+  pythonImportsCheck = [ "faraday_cli" ];
 
   meta = with lib; {
     description = "Command Line Interface for Faraday";
-    mainProgram = "faraday-cli";
     homepage = "https://github.com/infobyte/faraday-cli";
     changelog = "https://github.com/infobyte/faraday-cli/releases/tag/${version}";
-    license = with licenses; [ gpl3Only ];
+    license = licenses.gpl3Only;
     maintainers = with maintainers; [ fab ];
+    mainProgram = "faraday-cli";
   };
 }

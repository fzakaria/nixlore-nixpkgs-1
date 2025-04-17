From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] sosreport: refactor
Date: Thu, 17 Apr 2025 10:26:14 +0000
Message-ID: <399435.patch.6ce19c64d36b@nixpkgs.nixlore.dev>
In-Reply-To: <399435@nixpkgs.nixlore.dev>
References: <399435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399435/commits/6ce19c64d36b3b88bae1a99a876d9d3dc2a51917
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/logging/sosreport/default.nix | 16 +++++++++-------
 1 file changed, 9 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/logging/sosreport/default.nix b/pkgs/applications/logging/sosreport/default.nix
index baa79f420ca3..8e32db579795 100644
--- a/pkgs/applications/logging/sosreport/default.nix
+++ b/pkgs/applications/logging/sosreport/default.nix
@@ -3,7 +3,7 @@
   buildPythonPackage,
   fetchFromGitHub,
   gettext,
-  magic,
+  packaging,
   pexpect,
   pyyaml,
   setuptools,
@@ -12,23 +12,25 @@
 buildPythonPackage rec {
   pname = "sosreport";
   version = "4.9.1";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "sosreport";
     repo = "sos";
     tag = version;
-    sha256 = "sha256-97S8b4PfjUN8uzvp01PGCLs4J3CbwpJsgBKtY8kI0HE=";
+    hash = "sha256-97S8b4PfjUN8uzvp01PGCLs4J3CbwpJsgBKtY8kI0HE=";
   };
 
+  build-system = [ setuptools ];
+
   nativeBuildInputs = [
     gettext
   ];
 
-  propagatedBuildInputs = [
-    magic
+  dependencies = [
+    packaging
     pexpect
     pyyaml
-    setuptools
   ];
 
   # requires avocado-framework 94.0, latest version as of writing is 96.0
@@ -40,10 +42,10 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "sos" ];
 
-  meta = with lib; {
+  meta = {
     description = "Unified tool for collecting system logs and other debug information";
     homepage = "https://github.com/sosreport/sos";
-    license = licenses.gpl2Only;
+    license = lib.licenses.gpl2Only;
     maintainers = [ ];
   };
 }

From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] python312Packages.microsoft-kiota-authentication-azure: 1.1.0 -> 1.6.0
Date: Thu, 31 Oct 2024 17:45:00 +0000
Message-ID: <352671.patch.ad221068acf7@nixpkgs.nixlore.dev>
In-Reply-To: <352671@nixpkgs.nixlore.dev>
References: <352671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352671/commits/ad221068acf7e860edc2a1cb2059109388cce03b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../default.nix                                | 18 ++++++++++--------
 1 file changed, 10 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/microsoft-kiota-authentication-azure/default.nix b/pkgs/development/python-modules/microsoft-kiota-authentication-azure/default.nix
index 766a036ed76c..0d4cd6b2e1dd 100644
--- a/pkgs/development/python-modules/microsoft-kiota-authentication-azure/default.nix
+++ b/pkgs/development/python-modules/microsoft-kiota-authentication-azure/default.nix
@@ -4,7 +4,7 @@
   azure-core,
   buildPythonPackage,
   fetchFromGitHub,
-  flit-core,
+  poetry-core,
   microsoft-kiota-abstractions,
   opentelemetry-api,
   opentelemetry-sdk,
@@ -16,19 +16,21 @@
 
 buildPythonPackage rec {
   pname = "microsoft-kiota-authentication-azure";
-  version = "1.1.0";
+  version = "1.6.0";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
 
   src = fetchFromGitHub {
     owner = "microsoft";
-    repo = "kiota-authentication-azure-python";
-    rev = "refs/tags/v${version}";
-    hash = "sha256-JoR7qjAPNqtcV35AGwbyjhIro6AnFUZXXLHLOj7InY8=";
+    repo = "kiota-python";
+    rev = "refs/tags/${pname}-v${version}";
+    hash = "sha256-OlQ4Goz/cVAshBv0KUVBnBLMvSk982QFIgh25SJCSwM=";
   };
 
-  build-system = [ flit-core ];
+  sourceRoot = "source/packages/authentication/azure/";
+
+  build-system = [ poetry-core ];
 
   dependencies = [
     aiohttp
@@ -48,8 +50,8 @@ buildPythonPackage rec {
 
   meta = with lib; {
     description = "Kiota Azure authentication provider";
-    homepage = "https://github.com/microsoft/kiota-authentication-azure-python";
-    changelog = "https://github.com/microsoft/kiota-authentication-azure-python/blob/v${version}/CHANGELOG.md";
+    homepage = "https://github.com/microsoft/kiota-python";
+    changelog = "https://github.com/microsoft/kiota-python/releases/tag/microsoft-kiota-authentication-azure-v${version}";
     license = licenses.mit;
     maintainers = with maintainers; [ fab ];
   };

From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.azure-multiapi-storage: modernize and fix metadata
Date: Thu, 05 Dec 2024 20:02:04 +0000
Message-ID: <362188.patch.074f814e6260@nixpkgs.nixlore.dev>
In-Reply-To: <362188@nixpkgs.nixlore.dev>
References: <362188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362188/commits/074f814e62608953e7c6a22d56b9d385346aaf21
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 62fb70556cc6dcec730a78d2fecb6a93edc51755)
---
 .../python-modules/azure-multiapi-storage/default.nix      | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/azure-multiapi-storage/default.nix b/pkgs/development/python-modules/azure-multiapi-storage/default.nix
index e5e2ee63770e..600b5e515259 100644
--- a/pkgs/development/python-modules/azure-multiapi-storage/default.nix
+++ b/pkgs/development/python-modules/azure-multiapi-storage/default.nix
@@ -42,14 +42,13 @@ buildPythonPackage rec {
   doCheck = false;
 
   pythonImportsCheck = [
-    "azure.common"
     "azure.multiapi.storage"
   ];
 
-  meta = with lib; {
+  meta = {
     description = "Microsoft Azure Storage Client Library for Python with multi API version support";
-    homepage = "https://github.com/Azure/azure-sdk-for-python";
-    license = licenses.mit;
+    homepage = "https://github.com/Azure/azure-multiapi-storage-python";
+    license = lib.licenses.mit;
     maintainers = [ ];
   };
 }

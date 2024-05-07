From: "Enric Morales" <me@enric.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.python-keycloak: 2.6.0 -> 4.0.0
Date: Tue, 07 May 2024 20:58:50 +0000
Message-ID: <309942.patch.872ff673a4c4@nixpkgs.nixlore.dev>
In-Reply-To: <309942@nixpkgs.nixlore.dev>
References: <309942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309942/commits/872ff673a4c4b887ab30a8635589aa6db0c6f02f
X-GitHub-Login: kiike
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/python-keycloak/default.nix | 18 ++++++------------
 1 file changed, 6 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/python-keycloak/default.nix b/pkgs/development/python-modules/python-keycloak/default.nix
index a4adbf787aac..ca4f56cfd248 100644
--- a/pkgs/development/python-modules/python-keycloak/default.nix
+++ b/pkgs/development/python-modules/python-keycloak/default.nix
@@ -2,16 +2,16 @@
 , buildPythonPackage
 , fetchFromGitHub
 , poetry-core
-, python-jose
 , pythonOlder
 , requests
 , requests-toolbelt
-, urllib3
+, deprecation
+, jwcrypto
 }:
 
 buildPythonPackage rec {
   pname = "python-keycloak";
-  version = "2.6.0";
+  version = "4.0.0";
   format = "pyproject";
 
   disabled = pythonOlder "3.7";
@@ -20,22 +20,16 @@ buildPythonPackage rec {
     owner = "marcospereirampj";
     repo = "python-keycloak";
     rev = "v${version}";
-    hash = "sha256-cuj0gJlZDkbJ2HRSMcQvO4nxpjw65CKGEpWCL5sucvg=";
+    hash = "sha256-ZXS29bND4GsJNhTGiUsLo+4FYd8Tubvg/+PJ33tqovY=";
   };
 
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace 'version = "0.0.0"' 'version = "${version}"' \
-      --replace 'requests-toolbelt = "^0.9.1"' 'requests-toolbelt = "*"'
-  '';
-
   buildInputs = [
     poetry-core
   ];
 
   propagatedBuildInputs = [
-    python-jose
-    urllib3
+    deprecation
+    jwcrypto
     requests
     requests-toolbelt
   ];

From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python312Packages.python-keycloak: refactor
Date: Tue, 07 May 2024 20:58:51 +0000
Message-ID: <309942.patch.ccbc62189a64@nixpkgs.nixlore.dev>
In-Reply-To: <309942@nixpkgs.nixlore.dev>
References: <309942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309942/commits/ccbc62189a64a303670c884404572c130cd8c62f
X-GitHub-Login: kiike
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-keycloak/default.nix               | 21 ++++++++++++-------
 1 file changed, 14 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/python-keycloak/default.nix b/pkgs/development/python-modules/python-keycloak/default.nix
index ca4f56cfd248..cb3ff339beda 100644
--- a/pkgs/development/python-modules/python-keycloak/default.nix
+++ b/pkgs/development/python-modules/python-keycloak/default.nix
@@ -1,33 +1,39 @@
 { lib
 , buildPythonPackage
+, deprecation
 , fetchFromGitHub
+, jwcrypto
 , poetry-core
 , pythonOlder
 , requests
 , requests-toolbelt
-, deprecation
-, jwcrypto
 }:
 
 buildPythonPackage rec {
   pname = "python-keycloak";
   version = "4.0.0";
-  format = "pyproject";
+  pyproject = true;
 
-  disabled = pythonOlder "3.7";
+  disabled = pythonOlder "3.8";
 
   src = fetchFromGitHub {
     owner = "marcospereirampj";
     repo = "python-keycloak";
-    rev = "v${version}";
+    rev = "refs/tags/v${version}";
     hash = "sha256-ZXS29bND4GsJNhTGiUsLo+4FYd8Tubvg/+PJ33tqovY=";
   };
 
-  buildInputs = [
+  postPatch = ''
+    # Upstream doesn't set version
+    substituteInPlace pyproject.toml \
+      --replace-fail 'version = "0.0.0"' 'version = "${version}"'
+  '';
+
+  build-system = [
     poetry-core
   ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     deprecation
     jwcrypto
     requests
@@ -44,6 +50,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Provides access to the Keycloak API";
     homepage = "https://github.com/marcospereirampj/python-keycloak";
+    changelog = "https://github.com/marcospereirampj/python-keycloak/blob/v${version}/CHANGELOG.md";
     license = licenses.mit;
     maintainers = with maintainers; [ ];
   };

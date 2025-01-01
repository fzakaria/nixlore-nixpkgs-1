From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.keyrings-google-artifactregistry-auth: refactor
Date: Wed, 01 Jan 2025 04:47:38 +0000
Message-ID: <369855.patch.71b1e045ee91@nixpkgs.nixlore.dev>
In-Reply-To: <369855@nixpkgs.nixlore.dev>
References: <369855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369855/commits/71b1e045ee910b8e6410bb264a07910424ab8804
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../default.nix                               | 25 ++++++++-----------
 1 file changed, 11 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/python-modules/keyrings-google-artifactregistry-auth/default.nix b/pkgs/development/python-modules/keyrings-google-artifactregistry-auth/default.nix
index 337d89567415..efdda3549d12 100644
--- a/pkgs/development/python-modules/keyrings-google-artifactregistry-auth/default.nix
+++ b/pkgs/development/python-modules/keyrings-google-artifactregistry-auth/default.nix
@@ -5,31 +5,28 @@
   google-auth,
   keyring,
   pluggy,
-  pythonOlder,
   requests,
+  setuptools,
   setuptools-scm,
-  toml,
 }:
 
 buildPythonPackage rec {
-  pname = "keyrings.google-artifactregistry-auth";
+  pname = "keyrings-google-artifactregistry-auth";
   version = "1.1.2";
-
-  disabled = pythonOlder "3.6";
-
   pyproject = true;
 
   src = fetchPypi {
-    inherit pname version;
+    pname = "keyrings.google-artifactregistry-auth";
+    inherit version;
     hash = "sha256-vWq7cnQNLf60pcA8OxBcb326FpyqKd7jlZaU8fAsd94=";
   };
 
-  buildInputs = [
+  build-system = [
+    setuptools
     setuptools-scm
-    toml
   ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     google-auth
     keyring
     pluggy
@@ -41,11 +38,11 @@ buildPythonPackage rec {
   # upstream has no tests
   doCheck = false;
 
-  meta = with lib; {
+  meta = {
     changelog = "https://github.com/GoogleCloudPlatform/artifact-registry-python-tools/blob/main/HISTORY.md";
     description = "Python package which allows you to configure keyring to interact with Python repositories stored in Artifact Registry";
-    homepage = "https://pypi.org/project/keyrings.google-artifactregistry-auth";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ lovesegfault ];
+    homepage = "https://github.com/GoogleCloudPlatform/artifact-registry-python-tools";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ lovesegfault ];
   };
 }

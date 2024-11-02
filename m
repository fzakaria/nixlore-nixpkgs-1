From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/11] python312Packages.jupyterhub-ldapauthenticator: 1.3.2 -> 2.0.1
Date: Sat, 02 Nov 2024 01:07:02 +0000
Message-ID: <353035.patch.54785180cffe@nixpkgs.nixlore.dev>
In-Reply-To: <353035@nixpkgs.nixlore.dev>
References: <353035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353035/commits/54785180cffebdbfcafa7eddc8af481283c3eb7a
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff:
https://github.com/jupyterhub/ldapauthenticator/compare/1.3.2...2.0.1

Changelog:
https://github.com/jupyterhub/ldapauthenticator/blob/2.0.1/CHANGELOG.md
---
 .../jupyterhub-ldapauthenticator/default.nix  | 38 ++++++++++++++-----
 1 file changed, 29 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/jupyterhub-ldapauthenticator/default.nix b/pkgs/development/python-modules/jupyterhub-ldapauthenticator/default.nix
index c4da40729c0f..79c5c99ff99e 100644
--- a/pkgs/development/python-modules/jupyterhub-ldapauthenticator/default.nix
+++ b/pkgs/development/python-modules/jupyterhub-ldapauthenticator/default.nix
@@ -1,32 +1,52 @@
 {
   lib,
   buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
   jupyterhub,
   ldap3,
-  fetchPypi,
+  traitlets,
+  pytestCheckHook,
+  pytest-asyncio,
 }:
 
 buildPythonPackage rec {
   pname = "jupyterhub-ldapauthenticator";
-  version = "1.3.2";
-  format = "setuptools";
+  version = "2.0.1";
+  pyproject = true;
 
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "758081bbdb28b26313bb18c9d8aa2b8fcdc9162e4d3ab196c626567e64f1ab8b";
+  src = fetchFromGitHub {
+    owner = "jupyterhub";
+    repo = "ldapauthenticator";
+    rev = "refs/tags/${version}";
+    hash = "sha256-pb1d0dqu3VGCsuibpYgncbqCM9fz09yyoKGcKb14f4k=";
   };
 
-  # No tests implemented
-  doCheck = false;
+  build-system = [ setuptools ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     jupyterhub
     ldap3
+    traitlets
+  ];
+
+  pythonImportsCheck = [ "ldapauthenticator" ];
+
+  nativeCheckInputs = [
+    pytest-asyncio
+    pytestCheckHook
+  ];
+
+  disabledTests = [
+    # touch the socket
+    "test_allow_config"
+    "test_ldap_auth"
   ];
 
   meta = with lib; {
     description = "Simple LDAP Authenticator Plugin for JupyterHub";
     homepage = "https://github.com/jupyterhub/ldapauthenticator";
+    changelog = "https://github.com/jupyterhub/ldapauthenticator/blob/${version}/CHANGELOG.md";
     license = licenses.bsd3;
   };
 }

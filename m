From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python311Packages.gcs-oauth2-boto-plugin: 3.0 -> 3.2
Date: Sun, 05 May 2024 09:08:08 +0000
Message-ID: <309225.patch.d02ff3981876@nixpkgs.nixlore.dev>
In-Reply-To: <309225@nixpkgs.nixlore.dev>
References: <309225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309225/commits/d02ff3981876ef3c86ccf8f15f60641f4b86cbc0
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/GoogleCloudPlatform/gcs-oauth2-boto-plugin/compare/refs/tags/v3.0...v3.2

Changelog: https://github.com/GoogleCloudPlatform/gcs-oauth2-boto-plugin/releases/tag/v3.2
---
 .../gcs-oauth2-boto-plugin/default.nix        | 32 +++++++++++++------
 1 file changed, 22 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/gcs-oauth2-boto-plugin/default.nix b/pkgs/development/python-modules/gcs-oauth2-boto-plugin/default.nix
index 85e18fb12499..157c7572a4ca 100644
--- a/pkgs/development/python-modules/gcs-oauth2-boto-plugin/default.nix
+++ b/pkgs/development/python-modules/gcs-oauth2-boto-plugin/default.nix
@@ -4,6 +4,8 @@
 , fasteners
 , fetchFromGitHub
 , freezegun
+, google-auth
+, google-auth-httplib2
 , google-reauth
 , httplib2
 , oauth2client
@@ -13,33 +15,43 @@
 , pythonRelaxDepsHook
 , retry-decorator
 , rsa
+, setuptools
 , six
 }:
 
 buildPythonPackage rec {
   pname = "gcs-oauth2-boto-plugin";
-  version = "3.0";
-  format = "setuptools";
+  version = "3.2";
+  pyproject = true;
 
   disabled = pythonOlder "3.7";
 
   src = fetchFromGitHub {
     owner = "GoogleCloudPlatform";
-    repo = pname;
+    repo = "gcs-oauth2-boto-plugin";
     rev = "refs/tags/v${version}";
-    hash = "sha256-slTxh2j9VhLiSyiTmJIFFakzpzH/+mgilDRxx0VqqKQ=";
+    hash = "sha256-lEcty0Eqe2FvjMWkPBYHHM9eL5Wsqr53TGSS9bfCBrQ=";
   };
 
-  postPatch = ''
-    substituteInPlace setup.py \
-      --replace "rsa==4.7.2" "rsa" \
-      --replace "version='2.7'" "version='${version}'"
-  '';
+  pythonRelaxDeps = [
+    "google-auth"
+    "rsa"
+  ];
+
+  build-system = [
+    setuptools
+  ];
+
+  nativeBuildInputs = [
+    pythonRelaxDepsHook
+  ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     boto
     freezegun
+    google-auth
     google-reauth
+    google-auth-httplib2
     httplib2
     oauth2client
     pyopenssl

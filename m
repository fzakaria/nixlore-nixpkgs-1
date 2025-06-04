From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] python3Packages.google-auth-httplib2: cleanup, add deprecation notice as long description
Date: Wed, 04 Jun 2025 20:08:06 +0000
Message-ID: <414038.patch.0c25ba3fc1f7@nixpkgs.nixlore.dev>
In-Reply-To: <414038@nixpkgs.nixlore.dev>
References: <414038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414038/commits/0c25ba3fc1f7b7f759980f553eb76953a63157c1
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../google-auth-httplib2/default.nix               | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/google-auth-httplib2/default.nix b/pkgs/development/python-modules/google-auth-httplib2/default.nix
index ef1ad2a2fa90..2de939e96c2f 100644
--- a/pkgs/development/python-modules/google-auth-httplib2/default.nix
+++ b/pkgs/development/python-modules/google-auth-httplib2/default.nix
@@ -8,7 +8,6 @@
   mock,
   pytest-localserver,
   pytestCheckHook,
-  pythonOlder,
 }:
 
 buildPythonPackage rec {
@@ -16,8 +15,6 @@ buildPythonPackage rec {
   version = "0.2.0";
   format = "setuptools";
 
-  disabled = pythonOlder "3.7";
-
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-OKp7rfSPl08euYYXlOnAyyoFEaTsBnmx+IbRCPVkDgU=";
@@ -37,11 +34,16 @@ buildPythonPackage rec {
     pytest-localserver
   ];
 
-  meta = with lib; {
+  meta = {
     description = "Google Authentication Library: httplib2 transport";
+    longDescription = ''
+      The library was created to help clients migrate from oauth2client to google-auth,
+      however this library is no longer maintained. For any new usages please see
+      provided transport layers by google-auth library
+    '';
     homepage = "https://github.com/GoogleCloudPlatform/google-auth-library-python-httplib2";
     changelog = "https://github.com/googleapis/google-auth-library-python-httplib2/blob/v${version}/CHANGELOG.md";
-    license = licenses.asl20;
-    maintainers = [ ];
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.sarahec ];
   };
 }

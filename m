From: "Rob" <86313040+robert-manchester@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.amazon-ion: 0.10.0 -> 0.11.1; fix build
Date: Wed, 08 Nov 2023 11:58:33 +0000
Message-ID: <266252.patch.8647cd550b86@nixpkgs.nixlore.dev>
In-Reply-To: <266252@nixpkgs.nixlore.dev>
References: <266252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266252/commits/8647cd550b86ea655f7d7b8f13d82d6a94ceffa0
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

add dependencies needed for check and install
---
 .../python-modules/amazon-ion/default.nix       | 17 ++++++++++++-----
 1 file changed, 12 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/amazon-ion/default.nix b/pkgs/development/python-modules/amazon-ion/default.nix
index 0a2479dd38f4..fadd9a2976c1 100644
--- a/pkgs/development/python-modules/amazon-ion/default.nix
+++ b/pkgs/development/python-modules/amazon-ion/default.nix
@@ -1,15 +1,14 @@
 { lib
 , buildPythonPackage
 , fetchFromGitHub
-, jsonconversion
-, six
 , pytestCheckHook
 , pythonOlder
+, python3Packages
 }:
 
 buildPythonPackage rec {
   pname = "amazon-ion";
-  version = "0.10.0";
+  version = "0.11.1";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
@@ -20,7 +19,7 @@ buildPythonPackage rec {
     repo = "ion-python";
     rev = "refs/tags/v${version}";
     fetchSubmodules = true;
-    hash = "sha256-pCm3jd/dVqO/uIvT5N/w5yoUWU6ni62Pl2A862e+qSk=";
+    hash = "sha256-YUShPcD0KSayhn52jn2qUzjyAH2M1glFKCrd/faztGY=";
   };
 
   postPatch = ''
@@ -28,9 +27,17 @@ buildPythonPackage rec {
       --replace "'pytest-runner'," ""
   '';
 
-  propagatedBuildInputs = [
+  propagatedBuildInputs = with python3Packages; [
+    cbor
+    cbor2
+    docopt
     jsonconversion
+    protobuf
+    python-rapidjson
+    simplejson
     six
+    tabulate
+    ujson
   ];
 
   nativeCheckInputs = [

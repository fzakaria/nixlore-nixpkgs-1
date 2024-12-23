From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.signify: 0.6.0 -> 0.7.1
Date: Mon, 23 Dec 2024 03:02:22 +0000
Message-ID: <367535.patch.49ac7e120c5b@nixpkgs.nixlore.dev>
In-Reply-To: <367535@nixpkgs.nixlore.dev>
References: <367535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367535/commits/49ac7e120c5ba700bfcc046edd2313fc84c24522
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 777436f200691249e79fe322764e7db48cea08de)
---
 .../python-modules/signify/default.nix        | 22 ++++++++-----------
 1 file changed, 9 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/signify/default.nix b/pkgs/development/python-modules/signify/default.nix
index ec2bed3ce36f..95315287669b 100644
--- a/pkgs/development/python-modules/signify/default.nix
+++ b/pkgs/development/python-modules/signify/default.nix
@@ -6,8 +6,6 @@
   fetchFromGitHub,
   mscerts,
   oscrypto,
-  pyasn1,
-  pyasn1-modules,
   pytestCheckHook,
   pythonOlder,
   setuptools,
@@ -16,7 +14,7 @@
 
 buildPythonPackage rec {
   pname = "signify";
-  version = "0.6.0";
+  version = "0.7.1";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -24,19 +22,17 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "ralphje";
     repo = "signify";
-    rev = "refs/tags/v${version}";
-    hash = "sha256-29SyzqtZ1cI+1xrSPLFr63vwB5st/9i5b3FYtJn6eok=";
+    tag = "v${version}";
+    hash = "sha256-yQCb7vNbz+ZGftqlEUUh6UUuxwv5+zhvBJmUn1eNgqM=";
   };
 
-  nativeBuildInputs = [ setuptools ];
+  build-system = [ setuptools ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     asn1crypto
     certvalidator
     mscerts
     oscrypto
-    pyasn1
-    pyasn1-modules
     typing-extensions
   ];
 
@@ -44,11 +40,11 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [ pytestCheckHook ];
 
-  meta = with lib; {
-    changelog = "https://github.com/ralphje/signify/blob/${src.rev}/docs/changelog.rst";
+  meta = {
+    changelog = "https://github.com/ralphje/signify/blob/refs/tags/${src.tag}/docs/changelog.rst";
     description = "library that verifies PE Authenticode-signed binaries";
     homepage = "https://github.com/ralphje/signify";
-    license = licenses.mit;
-    maintainers = with maintainers; [ baloo ];
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ baloo ];
   };
 }

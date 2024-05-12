From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.ecdsa: use pyproject=true, enable testing
Date: Sun, 12 May 2024 11:44:01 +0000
Message-ID: <311040.patch.b9fa94ab9162@nixpkgs.nixlore.dev>
In-Reply-To: <311040@nixpkgs.nixlore.dev>
References: <311040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311040/commits/b9fa94ab9162c3e58f085f12ec86a216c33c5824
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ecdsa/default.nix          | 40 ++++++++++++-------
 1 file changed, 26 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/python-modules/ecdsa/default.nix b/pkgs/development/python-modules/ecdsa/default.nix
index 3380d0f09616..7d3bcbab98d1 100644
--- a/pkgs/development/python-modules/ecdsa/default.nix
+++ b/pkgs/development/python-modules/ecdsa/default.nix
@@ -1,28 +1,40 @@
-{ lib
-, buildPythonPackage
-, fetchPypi
-, pkgs
-, six
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  six,
+  pytestCheckHook,
+  hypothesis,
+  pkgs,
 }:
 
 buildPythonPackage rec {
   pname = "ecdsa";
   version = "0.19.0";
-  format = "setuptools";
+  pyproject = true;
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-YOqtEZllmQDdCvUh7UYreTu9+GdDKzlI6HQWrkyva/g=";
+  src = fetchFromGitHub {
+    owner = "tlsfuzzer";
+    repo = "python-ecdsa";
+    rev = "python-ecdsa-${version}";
+    hash = "sha256-yDhTlc0adNo+RzVpP+L4D73Av+NbcvJ1uNB2hUxXsBA=";
   };
 
-  propagatedBuildInputs = [ six ];
-  # Only needed for tests
-  nativeCheckInputs = [ pkgs.openssl ];
+  build-system = [ setuptools ];
+
+  dependencies = [ six ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    hypothesis
+    pkgs.openssl # Only needed for tests
+  ];
 
   meta = with lib; {
     description = "ECDSA cryptographic signature library";
-    homepage = "https://github.com/warner/python-ecdsa";
+    homepage = "https://github.com/tlsfuzzer/python-ecdsa";
     license = licenses.mit;
+    maintainers = with maintainers; [ ];
   };
-
 }

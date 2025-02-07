From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.pyzbar: switch to pyproject = true, misc cleanup
Date: Fri, 07 Feb 2025 17:54:51 +0000
Message-ID: <380152.patch.ab5798054510@nixpkgs.nixlore.dev>
In-Reply-To: <380152@nixpkgs.nixlore.dev>
References: <380152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380152/commits/ab5798054510314b016990c6594b4a4e2f92cc6e
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyzbar/default.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pyzbar/default.nix b/pkgs/development/python-modules/pyzbar/default.nix
index 3a5c0b6ff36f..df3157915943 100644
--- a/pkgs/development/python-modules/pyzbar/default.nix
+++ b/pkgs/development/python-modules/pyzbar/default.nix
@@ -7,23 +7,26 @@
   pillow,
   zbar,
   pytestCheckHook,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "pyzbar";
   version = "0.1.9";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "NaturalHistoryMuseum";
     repo = "pyzbar";
-    rev = "v${version}";
+    tag = "v${version}";
     sha256 = "8IZQY6qB4r1SUPItDlTDnVQuPs0I38K3yJ6LiPJuwbU=";
   };
 
+  build-system = [ setuptools ];
+
   buildInputs = [ zbar ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     pillow
     numpy
   ];
@@ -34,7 +37,7 @@ buildPythonPackage rec {
   # https://github.com/NixOS/nixpkgs/issues/7307
   postPatch = ''
     substituteInPlace pyzbar/zbar_library.py \
-      --replace \
+      --replace-fail \
         "find_library('zbar')" \
         '"${lib.getLib zbar}/lib/libzbar${stdenv.hostPlatform.extensions.sharedLibrary}"'
   '';

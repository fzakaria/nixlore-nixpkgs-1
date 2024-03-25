From: "mrtnvgr" <root@unixis.fun>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.razdel: bump version to latest master commit
Date: Mon, 25 Mar 2024 17:09:43 +0000
Message-ID: <298964.patch.816a175a624d@nixpkgs.nixlore.dev>
In-Reply-To: <298964@nixpkgs.nixlore.dev>
References: <298964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298964/commits/816a175a624d48acfd79a20712cc24d1ae527cd4
X-GitHub-Login: mrtnvgr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/razdel/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/razdel/default.nix b/pkgs/development/python-modules/razdel/default.nix
index 0c9ade3931f8..25ec75e4a9a7 100644
--- a/pkgs/development/python-modules/razdel/default.nix
+++ b/pkgs/development/python-modules/razdel/default.nix
@@ -1,6 +1,6 @@
 { lib
 , buildPythonPackage
-, fetchPypi
+, fetchFromGitHub
 , pytestCheckHook
 }:
 
@@ -9,9 +9,11 @@ buildPythonPackage rec {
   version = "0.5.0";
   format = "setuptools";
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-QzTA/f401OiIzw7YVJaMnfFPClR9+Qmnf0Y0+f/mJuY=";
+  src = fetchFromGitHub {
+    owner = "natasha";
+    repo = "razdel";
+    rev = "668dbe191a5cfd94bebf9155e2ffa5f94ff3fe33";
+    hash = "sha256-EPiwsbO/Bv0kzFsPyxro3DvZvJR6EXNIslgDnGsgVb8=";
   };
 
   nativeCheckInputs = [ pytestCheckHook ];

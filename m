From: "Pyrox" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.pyquaternion: Remove nose dependency
Date: Sat, 27 Jul 2024 16:51:51 +0000
Message-ID: <330459.patch.1156932aeb1b@nixpkgs.nixlore.dev>
In-Reply-To: <330459@nixpkgs.nixlore.dev>
References: <330459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330459/commits/1156932aeb1bebe5ba050a48de34af0e87549426
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyquaternion/default.nix     | 17 +++++++++++------
 1 file changed, 11 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/pyquaternion/default.nix b/pkgs/development/python-modules/pyquaternion/default.nix
index ac374c9572bb..b8897c4aac55 100644
--- a/pkgs/development/python-modules/pyquaternion/default.nix
+++ b/pkgs/development/python-modules/pyquaternion/default.nix
@@ -1,9 +1,9 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
+  fetchFromGitHub,
   numpy,
-  nose,
+  pytestCheckHook,
 }:
 
 buildPythonPackage rec {
@@ -11,9 +11,11 @@ buildPythonPackage rec {
   version = "0.9.9";
   format = "setuptools";
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-sfYa8hnLL+lmtft5oZISTy5jo/end6w8rfKVexqBvqg=";
+  src = fetchFromGitHub {
+    owner = "KieranWynn";
+    repo = "pyquaternion";
+    rev = "v${version}";
+    hash = "sha256-L0wT9DFUDRcmmN7OpmIDNvtQWQrM7iFnZt6R2xrJ+3A=";
   };
 
   # The VERSION.txt file is required for setup.py
@@ -24,7 +26,10 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [ numpy ];
 
-  nativeCheckInputs = [ nose ];
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pytestFlagsArray = [ "pyquaternion/test/" ];
+
   pythonImportsCheck = [ "pyquaternion" ];
 
   meta = with lib; {

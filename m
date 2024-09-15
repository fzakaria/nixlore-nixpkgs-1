From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] python3Packages.sounddevice: convert to pyproject, fix cross
Date: Sun, 15 Sep 2024 10:40:28 +0000
Message-ID: <342038.patch.5c360c370637@nixpkgs.nixlore.dev>
In-Reply-To: <342038@nixpkgs.nixlore.dev>
References: <342038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342038/commits/5c360c370637d1c8f6b21c749c3e9007bdb360c3
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/sounddevice/default.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/sounddevice/default.nix b/pkgs/development/python-modules/sounddevice/default.nix
index 34255f9cf51e..61f1f822020c 100644
--- a/pkgs/development/python-modules/sounddevice/default.nix
+++ b/pkgs/development/python-modules/sounddevice/default.nix
@@ -4,6 +4,7 @@
   buildPythonPackage,
   fetchPypi,
   isPy27,
+  setuptools,
   cffi,
   numpy,
   portaudio,
@@ -13,7 +14,7 @@
 buildPythonPackage rec {
   pname = "sounddevice";
   version = "0.5.0";
-  format = "setuptools";
+  pyproject = true;
   disabled = isPy27;
 
   src = fetchPypi {
@@ -21,12 +22,16 @@ buildPythonPackage rec {
     hash = "sha256-DelSd2VLPUA9nBXe08bO3zB+myfMnOe9mVookdDJVa8=";
   };
 
-  propagatedBuildInputs = [
+  build-system = [ setuptools ];
+
+  dependencies = [
     cffi
     numpy
     portaudio
   ];
 
+  nativeBuildInputs = [ cffi ];
+
   # No tests included nor upstream available.
   doCheck = false;
 

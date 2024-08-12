From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/28] python311Packages.adb-enhanced: modernize
Date: Mon, 12 Aug 2024 02:01:36 +0000
Message-ID: <334030.patch.5cf2740f074c@nixpkgs.nixlore.dev>
In-Reply-To: <334030@nixpkgs.nixlore.dev>
References: <334030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334030/commits/5cf2740f074c20fc589044621700dcbda29b24fb
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/adb-enhanced/default.nix           | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/adb-enhanced/default.nix b/pkgs/development/python-modules/adb-enhanced/default.nix
index 7ef10347207c..ad33e08ef8a9 100644
--- a/pkgs/development/python-modules/adb-enhanced/default.nix
+++ b/pkgs/development/python-modules/adb-enhanced/default.nix
@@ -3,6 +3,7 @@
   buildPythonPackage,
   docopt,
   fetchFromGitHub,
+  setuptools,
   jdk11,
   psutil,
   pythonOlder,
@@ -11,25 +12,27 @@
 buildPythonPackage rec {
   pname = "adb-enhanced";
   version = "2.5.24";
-  format = "setuptools";
+  pyproject = true;
 
   disabled = pythonOlder "3.7";
 
   src = fetchFromGitHub {
     owner = "ashishb";
-    repo = pname;
+    repo = "adb-enhanced";
     rev = "refs/tags/${version}";
     hash = "sha256-0HxeL6VGM+HTiAxs3NFRcEFbmH9q+0/pJdGyF1hl4hU=";
   };
 
-  propagatedBuildInputs = [
+  build-system = [ setuptools ];
+
+  dependencies = [
     psutil
     docopt
   ];
 
   postPatch = ''
     substituteInPlace adbe/adb_enhanced.py \
-      --replace "cmd = 'java" "cmd = '${jdk11}/bin/java"
+      --replace-fail "cmd = 'java" "cmd = '${jdk11}/bin/java"
   '';
 
   # Disable tests because they require a dedicated Android emulator

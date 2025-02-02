From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] snagboot: modernize
Date: Sun, 02 Feb 2025 07:27:43 +0000
Message-ID: <378751.patch.15d1616436b4@nixpkgs.nixlore.dev>
In-Reply-To: <378751@nixpkgs.nixlore.dev>
References: <378751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378751/commits/15d1616436b41db811017a8d249edd10dacae9cc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/snagboot/default.nix | 28 ++++++++++++---------
 1 file changed, 16 insertions(+), 12 deletions(-)

diff --git a/pkgs/applications/misc/snagboot/default.nix b/pkgs/applications/misc/snagboot/default.nix
index ba9287214e81..4a0070aa3463 100644
--- a/pkgs/applications/misc/snagboot/default.nix
+++ b/pkgs/applications/misc/snagboot/default.nix
@@ -2,25 +2,26 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  python3,
+  python3Packages,
   snagboot,
   testers,
   gitUpdater,
 }:
 
-python3.pkgs.buildPythonApplication rec {
+python3Packages.buildPythonApplication rec {
   pname = "snagboot";
   version = "2.1";
-  format = "pyproject";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "bootlin";
     repo = "snagboot";
-    rev = "v${version}";
+    tag = "v${version}";
     hash = "sha256-1WyCzfvcvDpYybxV2Jt/Ty4i2ywapJmEAZtlvxe3dpQ=";
   };
 
-  nativeBuildInputs = [
+  build-system = with python3Packages; [
+    setuptools
   ];
 
   pythonRemoveDeps = [
@@ -28,18 +29,21 @@ python3.pkgs.buildPythonApplication rec {
     "swig"
   ];
 
-  propagatedBuildInputs = with python3.pkgs; [
-    setuptools
+  dependencies = with python3Packages; [
+    pyyaml
     pyusb
     pyserial
-    crccheck
-    six
-    xmodem
-    pyyaml
-    libfdt
     tftpy
+    crccheck
+    # pylibfdt
+    # swig
+    packaging
   ];
 
+  optional-dependencies = with python3Packages; {
+    gui = [ kivy ];
+  };
+
   postInstall = lib.optionalString stdenv.hostPlatform.isLinux ''
     rules="src/snagrecover/50-snagboot.rules"
     if [ ! -f "$rules" ]; then

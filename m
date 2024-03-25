From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/20] Avoid top-level `with ...;` in pkgs/development/embedded/fpga/tinyprog/default.nix
Date: Mon, 25 Mar 2024 21:35:19 +0000
Message-ID: <299022.patch.973595c4b052@nixpkgs.nixlore.dev>
In-Reply-To: <299022@nixpkgs.nixlore.dev>
References: <299022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299022/commits/973595c4b0521b907d5f884ce07542bab08ff643
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../embedded/fpga/tinyprog/default.nix        | 23 ++++++++++++++++---
 1 file changed, 20 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/embedded/fpga/tinyprog/default.nix b/pkgs/development/embedded/fpga/tinyprog/default.nix
index e5a448b6fb3d..1e5f7d596fca 100644
--- a/pkgs/development/embedded/fpga/tinyprog/default.nix
+++ b/pkgs/development/embedded/fpga/tinyprog/default.nix
@@ -3,10 +3,27 @@
 , fetchFromGitHub
 }:
 
-with python3Packages; buildPythonApplication rec {
+let
+  inherit (lib) licenses maintainers substring;
+
+  inherit (python3Packages)
+    buildPythonApplication
+    intelhex
+    jsonmerge
+    packaging
+    pyserial
+    pyusb
+    setuptools
+    setuptools-scm
+    six
+    tqdm
+    ;
+in
+
+buildPythonApplication rec {
   pname = "tinyprog";
   # `python setup.py --version` from repo checkout
-  version = "1.0.24.dev114+g${lib.substring 0 7 src.rev}";
+  version = "1.0.24.dev114+g${substring 0 7 src.rev}";
 
   src = fetchFromGitHub {
     owner = "tinyfpga";
@@ -30,7 +47,7 @@ with python3Packages; buildPythonApplication rec {
 
   nativeBuildInputs = [ setuptools-scm ];
 
-  meta = with lib; {
+  meta = {
     homepage = "https://github.com/tinyfpga/TinyFPGA-Bootloader/tree/master/programmer";
     description = "Programmer for FPGA boards using the TinyFPGA USB Bootloader";
     mainProgram = "tinyprog";

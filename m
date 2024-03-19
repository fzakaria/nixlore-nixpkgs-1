From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 55/67] Avoid top-level `with ...;` in pkgs/development/tools/misc/nrfutil/default.nix
Date: Tue, 19 Mar 2024 23:08:06 +0000
Message-ID: <297289.patch.e9aa90553501@nixpkgs.nixlore.dev>
In-Reply-To: <297289@nixpkgs.nixlore.dev>
References: <297289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297289/commits/e9aa9055350182e96c2655d82433959d8f266911
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/misc/nrfutil/default.nix            | 25 ++++++++++++++++---
 1 file changed, 22 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/misc/nrfutil/default.nix b/pkgs/development/tools/misc/nrfutil/default.nix
index e0b65b4ccc75..d4944f9570c6 100644
--- a/pkgs/development/tools/misc/nrfutil/default.nix
+++ b/pkgs/development/tools/misc/nrfutil/default.nix
@@ -1,10 +1,29 @@
 { lib
-, stdenv
 , fetchFromGitHub
 , python3
 }:
 
-with python3.pkgs;
+let
+  inherit (lib) licenses maintainers platforms;
+
+  inherit (python3.pkgs)
+    behave
+    buildPythonApplication
+    click
+    crcmod
+    ecdsa
+    intelhex
+    libusb1
+    nose
+    pc-ble-driver-py
+    piccata
+    protobuf
+    pyserial
+    pyspinel
+    pyyaml
+    tqdm
+    ;
+in
 
 buildPythonApplication rec {
   pname = "nrfutil";
@@ -45,7 +64,7 @@ buildPythonApplication rec {
       --replace "protobuf >=3.17.3, < 4.0.0" "protobuf"
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Device Firmware Update tool for nRF chips";
     homepage = "https://github.com/NordicSemiconductor/pc-nrfutil";
     license = licenses.unfreeRedistributable;

From: "Leandro Reina" <leandro.reina@ororatech.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yakut: fix dependencies
Date: Sat, 10 Feb 2024 14:06:12 +0000
Message-ID: <287779.patch.b412d42add9d@nixpkgs.nixlore.dev>
In-Reply-To: <287779@nixpkgs.nixlore.dev>
References: <287779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287779/commits/b412d42add9de6d58d8839093d1a3ac61ca581fc
X-GitHub-Login: kip93
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/yakut/default.nix | 39 ++++++++++++-------
 1 file changed, 24 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/tools/misc/yakut/default.nix b/pkgs/development/tools/misc/yakut/default.nix
index c4f5d4e051c6..9fabbb56fd1d 100644
--- a/pkgs/development/tools/misc/yakut/default.nix
+++ b/pkgs/development/tools/misc/yakut/default.nix
@@ -1,16 +1,19 @@
-{ lib
-, buildPythonApplication
-, fetchPypi
-, stdenv
-, click
-, coloredlogs
-, psutil
-, pycyphal
-, pyserial
-, ruamel-yaml
-, requests
-, scipy
-, simplejson
+{
+  lib,
+  buildPythonApplication,
+  fetchPypi,
+  stdenv,
+  click,
+  coloredlogs,
+  mido,
+  psutil,
+  pycyphal,
+  pysdl2,
+  python-rtmidi,
+  ruamel-yaml,
+  requests,
+  scipy,
+  simplejson,
 }:
 
 buildPythonApplication rec {
@@ -25,18 +28,24 @@ buildPythonApplication rec {
 
   buildInputs = [
     (lib.getLib stdenv.cc.cc)
+  ];
+  dependencies = [
     click
     coloredlogs
     psutil
     pycyphal
-    pyserial
     ruamel-yaml
     requests
     scipy
     simplejson
   ];
+  optional-dependencies.joystick = [
+    pysdl2
+    mido
+    python-rtmidi
+  ];
 
-  # Can't seem to run the tests on nix
+  # All these require extra permissions and/or actual hardware connected
   doCheck = false;
 
   meta = with lib; {

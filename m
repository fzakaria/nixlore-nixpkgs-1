From: "eyjhb" <eyjhbb@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] arduino-mk: nixfmt
Date: Wed, 05 Jun 2024 08:44:43 +0000
Message-ID: <317386.patch.6056eae24cca@nixpkgs.nixlore.dev>
In-Reply-To: <317386@nixpkgs.nixlore.dev>
References: <317386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317386/commits/6056eae24cca67736a051c5db68a06df5d568cf0
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../embedded/arduino/arduino-mk/default.nix   | 20 ++++++++++++++-----
 1 file changed, 15 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/embedded/arduino/arduino-mk/default.nix b/pkgs/development/embedded/arduino/arduino-mk/default.nix
index b0d647c34b7d..5fc0902c0986 100644
--- a/pkgs/development/embedded/arduino/arduino-mk/default.nix
+++ b/pkgs/development/embedded/arduino/arduino-mk/default.nix
@@ -1,13 +1,20 @@
-{ stdenv, lib, fetchFromGitHub, fetchpatch, python3Packages, installShellFiles }:
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  fetchpatch,
+  python3Packages,
+  installShellFiles,
+}:
 
 stdenv.mkDerivation rec {
   version = "1.6.0-unstable-2021-08-02";
   pname = "arduino-mk";
 
   src = fetchFromGitHub {
-    owner  = "sudar";
-    repo   = "Arduino-Makefile";
-    rev    = "a1fbda0c53a75862bd7ac6285b70103ed04f70a6";
+    owner = "sudar";
+    repo = "Arduino-Makefile";
+    rev = "a1fbda0c53a75862bd7ac6285b70103ed04f70a6";
     sha256 = "sha256-sXFTkPv15RRzBna8eXeDjTYxLCDBiqBYqS2luwXN4kI=";
   };
 
@@ -19,7 +26,10 @@ stdenv.mkDerivation rec {
     })
   ];
 
-  nativeBuildInputs = [ python3Packages.wrapPython installShellFiles ];
+  nativeBuildInputs = [
+    python3Packages.wrapPython
+    installShellFiles
+  ];
   propagatedBuildInputs = with python3Packages; [ pyserial ];
   installPhase = ''
     mkdir $out

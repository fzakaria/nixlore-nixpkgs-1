From: "eyjhb" <eyjhbb@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] arduino-mk: 1.6.0 -> 1.6.0-unstable-2021-08-02
Date: Wed, 05 Jun 2024 08:44:42 +0000
Message-ID: <317386.patch.4ced8cde6bfa@nixpkgs.nixlore.dev>
In-Reply-To: <317386@nixpkgs.nixlore.dev>
References: <317386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317386/commits/4ced8cde6bfa443e1ee10c756d051a586ab6d3dd
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../embedded/arduino/arduino-mk/default.nix    | 18 +++++++++++++-----
 1 file changed, 13 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/embedded/arduino/arduino-mk/default.nix b/pkgs/development/embedded/arduino/arduino-mk/default.nix
index d5f506038ca6..b0d647c34b7d 100644
--- a/pkgs/development/embedded/arduino/arduino-mk/default.nix
+++ b/pkgs/development/embedded/arduino/arduino-mk/default.nix
@@ -1,21 +1,29 @@
-{ stdenv, lib, fetchFromGitHub, python3Packages, installShellFiles }:
+{ stdenv, lib, fetchFromGitHub, fetchpatch, python3Packages, installShellFiles }:
 
 stdenv.mkDerivation rec {
-  version = "1.6.0";
+  version = "1.6.0-unstable-2021-08-02";
   pname = "arduino-mk";
 
   src = fetchFromGitHub {
     owner  = "sudar";
     repo   = "Arduino-Makefile";
-    rev    = version;
-    sha256 = "0flpl97d2231gp51n3y4qvf3y1l8xzafi1sgpwc305vwc2h4dl2x";
+    rev    = "a1fbda0c53a75862bd7ac6285b70103ed04f70a6";
+    sha256 = "sha256-sXFTkPv15RRzBna8eXeDjTYxLCDBiqBYqS2luwXN4kI=";
   };
 
+  patches = [
+    # removes grep warnings - https://github.com/sudar/Arduino-Makefile/pull/678
+    (fetchpatch {
+      url = "https://github.com/sudar/Arduino-Makefile/pull/678/commits/b03ad3402f556296bfddbbe3fb5ae0db6a886dce.patch";
+      sha256 = "sha256-CzXbvoZAS4DRqrgQU59zgrIw6I0bda72S0N9f1MDmq8=";
+    })
+  ];
+
   nativeBuildInputs = [ python3Packages.wrapPython installShellFiles ];
   propagatedBuildInputs = with python3Packages; [ pyserial ];
   installPhase = ''
     mkdir $out
-    cp -rT $src $out
+    cp -rT . $out
     installManPage *.1
   '';
   postFixupPhase = ''

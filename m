From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/20] Avoid top-level `with ...;` in pkgs/development/tools/mbed-cli/default.nix
Date: Mon, 25 Mar 2024 21:35:09 +0000
Message-ID: <299022.patch.2ba18d7361cd@nixpkgs.nixlore.dev>
In-Reply-To: <299022@nixpkgs.nixlore.dev>
References: <299022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299022/commits/2ba18d7361cd089a19a4f407f8adc2e4d273b733
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/mbed-cli/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/mbed-cli/default.nix b/pkgs/development/tools/mbed-cli/default.nix
index f5d55ce10dfb..3aeb002758ba 100644
--- a/pkgs/development/tools/mbed-cli/default.nix
+++ b/pkgs/development/tools/mbed-cli/default.nix
@@ -1,6 +1,9 @@
 { lib, python3Packages, fetchPypi, git, mercurial }:
 
-with python3Packages;
+let
+  inherit (lib) licenses maintainers;
+  inherit (python3Packages) buildPythonApplication pytest;
+in
 
 buildPythonApplication rec {
   pname = "mbed-cli";
@@ -24,11 +27,10 @@ buildPythonApplication rec {
     pytest test
   '';
 
-  meta = with lib; {
+  meta = {
     homepage = "https://github.com/ARMmbed/mbed-cli";
     description = "Arm Mbed Command Line Interface";
     license = licenses.asl20;
     maintainers = with maintainers; [ ];
   };
 }
-

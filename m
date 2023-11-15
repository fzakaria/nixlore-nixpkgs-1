From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] garble: 0.8.0 -> 0.10.1
Date: Wed, 15 Nov 2023 09:16:11 +0000
Message-ID: <267633.patch.4166caeb4af2@nixpkgs.nixlore.dev>
In-Reply-To: <267633@nixpkgs.nixlore.dev>
References: <267633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267633/commits/4166caeb4af21d84fddf689198ac0b3ea67a2b4f
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/garble/default.nix | 22 +++++++++++++++-------
 1 file changed, 15 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/tools/garble/default.nix b/pkgs/development/tools/garble/default.nix
index 438d83405988..c8b0be849bdc 100644
--- a/pkgs/development/tools/garble/default.nix
+++ b/pkgs/development/tools/garble/default.nix
@@ -6,30 +6,38 @@
 }:
 buildGoModule rec {
   pname = "garble";
-  version = "0.8.0";
+  version = "0.10.1";
 
   src = fetchFromGitHub {
     owner = "burrowers";
     repo = pname;
     rev = "v${version}";
-    sha256 = "sha256-f7coWG1CS4UL8GGqwADx5CvIk2sPONPlWW+JgRhFsb8=";
+    hash = "sha256-7HWE5OyeUkXJ66xYpeRbBT966vz8FC1BhXRahzNzcfs=";
   };
 
-  vendorHash = "sha256-SOdIlu0QrQokl9j9Ff594+1K6twU1mCuECFQaVKaPV4=";
-
-  # Used for some of the tests.
-  nativeCheckInputs = [git];
+  vendorHash = "sha256-su3rl3kINP9rQejs0u2x7JVksEK54xoeOL2GBz08FTM=";
 
   preBuild = lib.optionalString (!stdenv.isx86_64) ''
     # The test assumex amd64 assembly
     rm testdata/script/asm.txtar
   '';
 
+  # Used for some of the tests.
+  nativeCheckInputs = [ git ];
+
+  checkFlags = [
+    # See https://github.com/burrowers/garble/issues/609.
+    "-skip=TestScript/gogarble"
+  ];
+
+  preCheck = ''
+    export HOME="$(mktemp -d)"
+  '';
+
   meta = {
     description = "Obfuscate Go code by wrapping the Go toolchain";
     homepage = "https://github.com/burrowers/garble/";
     maintainers = with lib.maintainers; [ davhau ];
     license = lib.licenses.bsd3;
-    broken = stdenv.isDarwin; # never built on Hydra https://hydra.nixos.org/job/nixpkgs/trunk/garble.x86_64-darwin
   };
 }

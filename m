From: "Troels Henriksen" <athas@sigkill.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] smlfut: 1.3.0 -> 1.6.2
Date: Mon, 28 Oct 2024 13:23:28 +0000
Message-ID: <351881.patch.8ccc5fb53a76@nixpkgs.nixlore.dev>
In-Reply-To: <351881@nixpkgs.nixlore.dev>
References: <351881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351881/commits/8ccc5fb53a766cb7e475505ea54227351a1f6d6e
X-GitHub-Login: athas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sm/smlfut/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/sm/smlfut/package.nix b/pkgs/by-name/sm/smlfut/package.nix
index 7caafc4db345..97ade088ed57 100644
--- a/pkgs/by-name/sm/smlfut/package.nix
+++ b/pkgs/by-name/sm/smlfut/package.nix
@@ -1,14 +1,14 @@
-{ lib, stdenv, fetchFromGitHub, mlton, futhark }:
+{ lib, stdenv, fetchFromGitHub, mlton, mlkit, futhark }:
 
 stdenv.mkDerivation rec {
   pname = "smlfut";
-  version = "1.3.0";
+  version = "1.6.2";
 
   src = fetchFromGitHub {
     owner = "diku-dk";
     repo = "smlfut";
     rev = "v${version}";
-    hash = "sha256-Oj5+UNtV2GKB2GNsSFKePVpa1msSZwwJI/YElwBSH98=";
+    hash = "sha256-0Bqgoyp43Y961BMghJFBUx+1lcM2HHlPDjPyLHquWiE=";
   };
 
   enableParallelBuilding = true;
@@ -21,7 +21,7 @@ stdenv.mkDerivation rec {
 
   doCheck = true;
 
-  nativeCheckInputs = [ futhark ];
+  nativeCheckInputs = [ futhark mlkit ];
 
   checkTarget = "run_test";
 

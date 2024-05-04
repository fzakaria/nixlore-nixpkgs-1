From: "birkb" <birk@batchworks.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] whitespaces fixed
Date: Sat, 04 May 2024 11:17:02 +0000
Message-ID: <309022.patch.ad9d80ae44f3@nixpkgs.nixlore.dev>
In-Reply-To: <309022@nixpkgs.nixlore.dev>
References: <309022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309022/commits/ad9d80ae44f347f2d08e6fa88c38d1ff900b00e6
X-GitHub-Login: birkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: birkb <birk@batchworks.de>
---
 pkgs/os-specific/linux/drbd/driver.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/os-specific/linux/drbd/driver.nix b/pkgs/os-specific/linux/drbd/driver.nix
index c1bddcdd5cf3..c2e222ad2f1f 100644
--- a/pkgs/os-specific/linux/drbd/driver.nix
+++ b/pkgs/os-specific/linux/drbd/driver.nix
@@ -11,11 +11,11 @@ stdenv.mkDerivation (finalAttrs: {
 
   hardeningDisable = [ "pic" ];
 
-  nativeBuildInputs = [ 
-    kernel.moduleBuildDependencies 
-    flex 
-    coccinelle 
-    python3 
+  nativeBuildInputs = [
+    kernel.moduleBuildDependencies
+    flex
+    coccinelle
+    python3
   ];
 
   makeFlags = kernel.makeFlags ++ [
@@ -30,7 +30,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   postPatch = ''
     patchShebangs .
-    substituteInPlace Makefile --replace 'SHELL=/bin/bash' 'SHELL=${ builtins.getEnv "SHELL" }'
+    substituteInPlace Makefile --replace 'SHELL=/bin/bash' 'SHELL=${builtins.getEnv "SHELL"}'
   '';
 
   passthru.tests.drbd-driver = nixosTests.drbd-driver;

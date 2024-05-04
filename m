From: "birkb" <birk@batchworks.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] whitespaces fixed
Date: Sat, 04 May 2024 11:17:01 +0000
Message-ID: <309022.patch.79f764761b96@nixpkgs.nixlore.dev>
In-Reply-To: <309022@nixpkgs.nixlore.dev>
References: <309022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309022/commits/79f764761b96d0997bc4bf829f947c19b7ef14f9
X-GitHub-Login: birkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: birkb <birk@batchworks.de>
---
 pkgs/os-specific/linux/drbd/driver.nix | 22 +++++++++++-----------
 1 file changed, 11 insertions(+), 11 deletions(-)

diff --git a/pkgs/os-specific/linux/drbd/driver.nix b/pkgs/os-specific/linux/drbd/driver.nix
index 85bc2a4caf93..c1bddcdd5cf3 100644
--- a/pkgs/os-specific/linux/drbd/driver.nix
+++ b/pkgs/os-specific/linux/drbd/driver.nix
@@ -3,19 +3,19 @@
 stdenv.mkDerivation (finalAttrs: {
   pname = "drbd";
   version = "9.2.9";
-  
-   src = fetchurl {
+
+  src = fetchurl {
     url = "https://pkg.linbit.com//downloads/drbd/9/${finalAttrs.pname}-${finalAttrs.version}.tar.gz";
     hash = "sha256-MLG0hGvAjjkNxhszbpnb8fkzWUQC1zPhkeOaU0V5x3g=";
   };
 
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
@@ -27,10 +27,10 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   installFlags = [ "INSTALL_MOD_PATH=${placeholder "out"}" ];
-  
+
   postPatch = ''
     patchShebangs .
-    substituteInPlace Makefile --replace 'SHELL=/bin/bash' 'SHELL=${builtins.getEnv "SHELL"}'
+    substituteInPlace Makefile --replace 'SHELL=/bin/bash' 'SHELL=${ builtins.getEnv "SHELL" }'
   '';
 
   passthru.tests.drbd-driver = nixosTests.drbd-driver;
@@ -42,8 +42,8 @@ stdenv.mkDerivation (finalAttrs: {
     platforms = platforms.linux;
     maintainers = with maintainers; [ birkb ];
     longDescription = ''
-       DRBD is a software-based, shared-nothing, replicated storage solution
-       mirroring the content of block devices (hard disks, partitions, logical volumes, and so on) between hosts.
+      DRBD is a software-based, shared-nothing, replicated storage solution
+      mirroring the content of block devices (hard disks, partitions, logical volumes, and so on) between hosts.
     '';
   };
 })

From: "birkb" <birk@batchworks.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] minor rewrite - for better readability
Date: Sat, 04 May 2024 11:17:05 +0000
Message-ID: <309022.patch.ff8f1683c330@nixpkgs.nixlore.dev>
In-Reply-To: <309022@nixpkgs.nixlore.dev>
References: <309022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309022/commits/ff8f1683c33017af22942b6df2087badc563f7dc
X-GitHub-Login: birkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: birkb <birk@batchworks.de>
---
 nixos/tests/drbd-driver.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/nixos/tests/drbd-driver.nix b/nixos/tests/drbd-driver.nix
index e7973ab5cacc..b1ec0de4ecd9 100644
--- a/nixos/tests/drbd-driver.nix
+++ b/nixos/tests/drbd-driver.nix
@@ -1,14 +1,14 @@
 import ./make-test-python.nix ({ lib, pkgs, ... }: {
   name = "drbd-driver";
-  meta = with pkgs.lib.maintainers; {
-    maintainers = [ birkb ];
-  };
+  meta.maintainers = with pkgs.lib.maintainers; [ birkb ];
 
   nodes = {
     machine = { config, pkgs, ... }: {
-      boot.kernelModules = [ "drbd" ];
-      boot.extraModulePackages = with config.boot.kernelPackages; [ drbd ];
-      boot.kernelPackages = pkgs.linuxPackages;
+      boot = {
+        kernelModules = [ "drbd" ];
+        extraModulePackages = with config.boot.kernelPackages; [ drbd ];
+        kernelPackages = pkgs.linuxPackages;
+      };
     };
   };
 

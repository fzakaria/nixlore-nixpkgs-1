From: "April John" <aprl@acab.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tuxedo-drivers: add update script
Date: Wed, 23 Apr 2025 16:07:01 +0000
Message-ID: <401169.patch.01af132eb6e1@nixpkgs.nixlore.dev>
In-Reply-To: <401169@nixpkgs.nixlore.dev>
References: <401169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401169/commits/01af132eb6e1b977682817ec61c776d04f80b6df
X-GitHub-Login: aprilthepink
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/tuxedo-drivers/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/os-specific/linux/tuxedo-drivers/default.nix b/pkgs/os-specific/linux/tuxedo-drivers/default.nix
index e5769c7bc36f..9ddf1fc3763f 100644
--- a/pkgs/os-specific/linux/tuxedo-drivers/default.nix
+++ b/pkgs/os-specific/linux/tuxedo-drivers/default.nix
@@ -6,6 +6,7 @@
   kernelModuleMakeFlags,
   kmod,
   pahole,
+  gitUpdater
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -29,6 +30,10 @@ stdenv.mkDerivation (finalAttrs: {
     "INSTALL_MOD_PATH=${placeholder "out"}"
   ];
 
+  passthru.updateScript = gitUpdater {
+    rev-prefix = "v";
+  };
+
   meta = {
     broken = stdenv.hostPlatform.isAarch64 || (lib.versionOlder kernel.version "5.5");
     description = "Keyboard and hardware I/O driver for TUXEDO Computers laptops";

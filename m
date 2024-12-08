From: "mksafavi" <mksafavi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] new-lg4ff: enable ffb_leds
Date: Sun, 08 Dec 2024 04:52:30 +0000
Message-ID: <363061.patch.592882596f89@nixpkgs.nixlore.dev>
In-Reply-To: <363061@nixpkgs.nixlore.dev>
References: <363061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363061/commits/592882596f89adbda9693ec51909ae698aed4f2c
X-GitHub-Login: mksafavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/new-lg4ff/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/os-specific/linux/new-lg4ff/default.nix b/pkgs/os-specific/linux/new-lg4ff/default.nix
index b87df20fa5c2..615b8b87798d 100644
--- a/pkgs/os-specific/linux/new-lg4ff/default.nix
+++ b/pkgs/os-specific/linux/new-lg4ff/default.nix
@@ -13,6 +13,10 @@ stdenv.mkDerivation {
 
   preBuild = ''
     substituteInPlace Makefile --replace-fail "modules_install" "INSTALL_MOD_PATH=$out modules_install"
+    substituteInPlace hid-lg4ff.c --replace-fail "#include \"hid-ids.h\"" "
+    #include \"hid-ids.h\"
+    #define CONFIG_LEDS_CLASS 1
+    "
     sed -i '/depmod/d' Makefile
     sed -i "10i\\\trmmod hid-logitech 2> /dev/null || true" Makefile
     sed -i "11i\\\trmmod hid-logitech-new 2> /dev/null || true" Makefile

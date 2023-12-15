From: "Gustavo Araiza" <57430880+garaiza-93@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.mupen64plus: patch for larger ROMs
Date: Fri, 15 Dec 2023 00:14:40 +0000
Message-ID: <274327.patch.55b8a7e2c4c1@nixpkgs.nixlore.dev>
In-Reply-To: <274327@nixpkgs.nixlore.dev>
References: <274327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274327/commits/55b8a7e2c4c19c925ea603a416c52ed55cf30913
X-GitHub-Login: garaiza-93
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/retroarch/cores.nix     |  1 +
 .../patches/mupen64plus-larger_cart_rom.patch       | 13 +++++++++++++
 2 files changed, 14 insertions(+)
 create mode 100644 pkgs/applications/emulators/retroarch/patches/mupen64plus-larger_cart_rom.patch

diff --git a/pkgs/applications/emulators/retroarch/cores.nix b/pkgs/applications/emulators/retroarch/cores.nix
index 185187a9e3b0..9ed89381cf87 100644
--- a/pkgs/applications/emulators/retroarch/cores.nix
+++ b/pkgs/applications/emulators/retroarch/cores.nix
@@ -643,6 +643,7 @@ in
 
   mupen64plus = mkLibretroCore {
     core = "mupen64plus-next";
+    patches = [ ./patches/mupen64plus-larger_cart_rom.patch ];
     src = getCoreSrc "mupen64plus";
     extraBuildInputs = [ libGLU libGL libpng nasm xorg.libX11 ];
     makefile = "Makefile";
diff --git a/pkgs/applications/emulators/retroarch/patches/mupen64plus-larger_cart_rom.patch b/pkgs/applications/emulators/retroarch/patches/mupen64plus-larger_cart_rom.patch
new file mode 100644
index 000000000000..7d636e818d1e
--- /dev/null
+++ b/pkgs/applications/emulators/retroarch/patches/mupen64plus-larger_cart_rom.patch
@@ -0,0 +1,13 @@
+diff --git a/src/device/cart/cart_rom.c b/src/device/cart/cart_rom.c
+index 86657df1..64233b75 100644
+--- a/mupen64plus-core/src/device/cart/cart_rom.c
++++ b/mupen64plus-core/src/device/cart/cart_rom.c
+@@ -32,7 +32,7 @@
+ #define __STDC_FORMAT_MACROS
+ #include <inttypes.h>
+ 
+-#define CART_ROM_ADDR_MASK UINT32_C(0x03ffffff);
++#define CART_ROM_ADDR_MASK UINT32_C(0x0fffffff);
+ 
+ 
+ void init_cart_rom(struct cart_rom* cart_rom,

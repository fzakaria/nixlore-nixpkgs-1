From: "Gustavo Araiza" <57430880+garaiza-93@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mupen64plus: Add patch to run larger ROMs
Date: Thu, 14 Dec 2023 22:00:14 +0000
Message-ID: <274312.patch.cabcbb5a6d73@nixpkgs.nixlore.dev>
In-Reply-To: <274312@nixpkgs.nixlore.dev>
References: <274312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274312/commits/cabcbb5a6d73f02411b2c36c91814f7574bc8fc8
X-GitHub-Login: garaiza-93
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/mupen64plus/default.nix |  1 +
 .../emulators/mupen64plus/larger_cart_rom.patch     | 13 +++++++++++++
 2 files changed, 14 insertions(+)
 create mode 100644 pkgs/applications/emulators/mupen64plus/larger_cart_rom.patch

diff --git a/pkgs/applications/emulators/mupen64plus/default.nix b/pkgs/applications/emulators/mupen64plus/default.nix
index ba8c69cfb3e0..fa97edb295ae 100644
--- a/pkgs/applications/emulators/mupen64plus/default.nix
+++ b/pkgs/applications/emulators/mupen64plus/default.nix
@@ -20,6 +20,7 @@ stdenv.mkDerivation rec {
       stripLen = 1;
       extraPrefix = "source/mupen64plus-core/";
     })
+    ./larger_cart_rom.patch
   ];
 
   nativeBuildInputs = [ pkg-config nasm ];
diff --git a/pkgs/applications/emulators/mupen64plus/larger_cart_rom.patch b/pkgs/applications/emulators/mupen64plus/larger_cart_rom.patch
new file mode 100644
index 000000000000..103e4466e9a2
--- /dev/null
+++ b/pkgs/applications/emulators/mupen64plus/larger_cart_rom.patch
@@ -0,0 +1,13 @@
+diff --git a/src/device/cart/cart_rom.c b/src/device/cart/cart_rom.c
+index 86657df1..64233b75 100644
+--- a/src/device/cart/cart_rom.c
++++ b/src/device/cart/cart_rom.c
+@@ -32,7 +32,7 @@
+ #define __STDC_FORMAT_MACROS
+ #include <inttypes.h>
+ 
+-#define CART_ROM_ADDR_MASK UINT32_C(0x03ffffff);
++#define CART_ROM_ADDR_MASK UINT32_C(0x0fffffff);
+ 
+ 
+ void init_cart_rom(struct cart_rom* cart_rom,

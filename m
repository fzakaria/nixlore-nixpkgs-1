From: "Rick van Schijndel" <rol3517@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] wlogout: fix cross-compilation to aarch64
Date: Fri, 19 Apr 2024 06:22:42 +0000
Message-ID: <305241.patch.b009ae0d4506@nixpkgs.nixlore.dev>
In-Reply-To: <305241@nixpkgs.nixlore.dev>
References: <305241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305241/commits/b009ae0d4506edfc79606cd20e7acd3bf7e53abc
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wl/wlogout/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/wl/wlogout/package.nix b/pkgs/by-name/wl/wlogout/package.nix
index 0107dbad89ba..84ccda8d22b2 100644
--- a/pkgs/by-name/wl/wlogout/package.nix
+++ b/pkgs/by-name/wl/wlogout/package.nix
@@ -64,6 +64,16 @@ stdenv.mkDerivation (finalAttrs: {
 
     substituteInPlace main.c \
       --replace "/etc/wlogout" "$out/etc/wlogout"
+
+    # aarch64 build (cross-compilation) fails with -Werror like this:
+    # aarch64-unknown-linux-gnu-gcc ... -D_FILE_OFFSET_BITS=64 -Wall -Winvalid-pch -Werror -std=c11 -Wno-unused-parameter -Wno-unused-result -Wno-missing-braces -MD -MQ wlogout.p/main.c.o -MF wlogout.p/main.c.o.d -o wlogout.p/main.c.o -c ../main.c
+    # ../main.c: In function 'set_fullscreen':
+    # ../main.c:499:17: error: unused variable 'mon' [-Werror=unused-variable]
+    # 499 |     GdkMonitor *mon = gdk_display_get_monitor(gdk_display_get_default(), monitor);
+    #     |                 ^~~
+    # cc1: all warnings being treated as errors
+    substituteInPlace meson.build \
+      --replace-warn "werror=true" "werror=false"
   '';
 
   passthru = {

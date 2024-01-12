From: "midchildan" <git@midchildan.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] svox: extend target platform to unix
Date: Fri, 12 Jan 2024 19:07:26 +0000
Message-ID: <280559.patch.2ff01338b7af@nixpkgs.nixlore.dev>
In-Reply-To: <280559@nixpkgs.nixlore.dev>
References: <280559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280559/commits/2ff01338b7af55dead05272be928d9c0eb6d9fe0
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/svox/default.nix      |  4 +++-
 .../svox/fix-darwin-endian-h-include.patch    | 21 +++++++++++++++++++
 2 files changed, 24 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/applications/audio/svox/fix-darwin-endian-h-include.patch

diff --git a/pkgs/applications/audio/svox/default.nix b/pkgs/applications/audio/svox/default.nix
index 044fd176481f..811e3cd1c8d2 100644
--- a/pkgs/applications/audio/svox/default.nix
+++ b/pkgs/applications/audio/svox/default.nix
@@ -12,6 +12,8 @@ stdenv.mkDerivation {
     sha256 = "0k3m7vh1ak9gmxd83x29cvhzfkybgz5hnlhd9xj19l1bjyx84s8v";
   };
 
+  patches = [ ./fix-darwin-endian-h-include.patch ];
+
   postPatch = ''
     cd pico
   '';
@@ -23,7 +25,7 @@ stdenv.mkDerivation {
   meta = with lib; {
     description = "Text-to-speech engine";
     homepage = "https://android.googlesource.com/platform/external/svox";
-    platforms = platforms.linux;
+    platforms = platforms.unix;
     license = licenses.asl20;
     maintainers = with maintainers; [ abbradar ];
   };
diff --git a/pkgs/applications/audio/svox/fix-darwin-endian-h-include.patch b/pkgs/applications/audio/svox/fix-darwin-endian-h-include.patch
new file mode 100644
index 000000000000..1d40c119746a
--- /dev/null
+++ b/pkgs/applications/audio/svox/fix-darwin-endian-h-include.patch
@@ -0,0 +1,21 @@
+diff --git a/pico/lib/picopltf.h b/pico/lib/picopltf.h
+index e206b6a..8af8663 100644
+--- a/pico/lib/picopltf.h
++++ b/pico/lib/picopltf.h
+@@ -66,7 +66,16 @@
+ #define PICO_PLATFORM_STRING "UnknownPlatform"
+ #endif
+ 
++#if defined(__FreeBSD__)
++#define __BYTE_ORDER _BYTE_ORDER
++#define __BIG_ENDIAN _BIG_ENDIAN
++#include <sys/endian.h>
++#elif (PICO_PLATFORM == PICO_MacOSX)
++#include <machine/endian.h>
++#else
+ #include <endian.h>
++#endif
++
+ #if __BYTE_ORDER == __BIG_ENDIAN
+ #define PICO_ENDIANNESS ENDIANNESS_BIG
+ #else

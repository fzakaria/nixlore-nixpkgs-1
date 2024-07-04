From: "midchildan" <git@midchildan.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] svox: extend target platform to unix
Date: Thu, 04 Jul 2024 20:37:43 +0000
Message-ID: <324666.patch.ca6ae0d5e7c0@nixpkgs.nixlore.dev>
In-Reply-To: <324666@nixpkgs.nixlore.dev>
References: <324666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324666/commits/ca6ae0d5e7c09ca6b422ff74b1229cf62c1227c2
X-GitHub-Login: eliandoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/svox/default.nix      |  4 +++-
 .../svox/fix-darwin-endian-h-include.patch    | 21 +++++++++++++++++++
 2 files changed, 24 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/applications/audio/svox/fix-darwin-endian-h-include.patch

diff --git a/pkgs/applications/audio/svox/default.nix b/pkgs/applications/audio/svox/default.nix
index acd1de1a20c9..ed52e8caa7eb 100644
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
     mainProgram = "pico2wave";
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

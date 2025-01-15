From: "midchildan" <git@midchildan.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] svox: extend target platform to unix
Date: Wed, 15 Jan 2025 06:11:53 +0000
Message-ID: <373940.patch.9d5724790777@nixpkgs.nixlore.dev>
In-Reply-To: <373940@nixpkgs.nixlore.dev>
References: <373940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373940/commits/9d572479077735c693a91b518118f9d6272ca8cc
X-GitHub-Login: pitkling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from draft PR #324666)
---
 .../sv/svox/fix-darwin-endian-h-include.patch | 21 +++++++++++++++++++
 pkgs/by-name/sv/svox/package.nix              |  4 +++-
 2 files changed, 24 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/sv/svox/fix-darwin-endian-h-include.patch

diff --git a/pkgs/by-name/sv/svox/fix-darwin-endian-h-include.patch b/pkgs/by-name/sv/svox/fix-darwin-endian-h-include.patch
new file mode 100644
index 000000000000..1d40c119746a
--- /dev/null
+++ b/pkgs/by-name/sv/svox/fix-darwin-endian-h-include.patch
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
diff --git a/pkgs/by-name/sv/svox/package.nix b/pkgs/by-name/sv/svox/package.nix
index 7664f0433575..79bf5e860b35 100644
--- a/pkgs/by-name/sv/svox/package.nix
+++ b/pkgs/by-name/sv/svox/package.nix
@@ -18,6 +18,8 @@ stdenv.mkDerivation {
     sha256 = "0k3m7vh1ak9gmxd83x29cvhzfkybgz5hnlhd9xj19l1bjyx84s8v";
   };
 
+  patches = [ ./fix-darwin-endian-h-include.patch ];
+
   postPatch = ''
     cd pico
   '';
@@ -29,7 +31,7 @@ stdenv.mkDerivation {
   meta = with lib; {
     description = "Text-to-speech engine";
     homepage = "https://android.googlesource.com/platform/external/svox";
-    platforms = platforms.linux;
+    platforms = platforms.unix;
     license = licenses.asl20;
     maintainers = with maintainers; [ abbradar ];
     mainProgram = "pico2wave";

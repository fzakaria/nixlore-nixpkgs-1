From: "Peter Kling" <1018801+pitkling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] svox: 2018-02-14 -> 2021-05-06 + darwin fix
Date: Tue, 21 Jan 2025 07:46:06 +0000
Message-ID: <375450.patch.39bb5cb5c89d@nixpkgs.nixlore.dev>
In-Reply-To: <375450@nixpkgs.nixlore.dev>
References: <375450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375450/commits/39bb5cb5c89dc4145ecca2c1726ac46051855423
X-GitHub-Login: pitkling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sv/svox/fix-compilation-darwin.patch | 15 +++++++++++++++
 pkgs/by-name/sv/svox/package.nix                  | 13 +++++++++----
 2 files changed, 24 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/by-name/sv/svox/fix-compilation-darwin.patch

diff --git a/pkgs/by-name/sv/svox/fix-compilation-darwin.patch b/pkgs/by-name/sv/svox/fix-compilation-darwin.patch
new file mode 100644
index 000000000000..84f1aa3e7e65
--- /dev/null
+++ b/pkgs/by-name/sv/svox/fix-compilation-darwin.patch
@@ -0,0 +1,15 @@
+diff --git a/pico/lib/picopltf.h b/pico/lib/picopltf.h
+index 9b7cffd..f0f129b 100644
+--- a/pico/lib/picopltf.h
++++ b/pico/lib/picopltf.h
+@@ -70,6 +70,10 @@
+ #define __BYTE_ORDER _BYTE_ORDER
+ #define __BIG_ENDIAN _BIG_ENDIAN
+ #include <sys/endian.h>
++#elif (PICO_PLATFORM == PICO_MacOSX)
++#define __BYTE_ORDER BYTE_ORDER
++#define __BIG_ENDIAN BIG_ENDIAN
++#include <machine/endian.h>
+ #else
+ #include <endian.h>
+ #endif
diff --git a/pkgs/by-name/sv/svox/package.nix b/pkgs/by-name/sv/svox/package.nix
index dcd3e554d653..6c329a30c110 100644
--- a/pkgs/by-name/sv/svox/package.nix
+++ b/pkgs/by-name/sv/svox/package.nix
@@ -8,16 +8,21 @@
 
 stdenv.mkDerivation {
   pname = "svox";
-  version = "2018-02-14";
+  version = "0-unstable-2021-05-06";
 
   # basically took the source code from android and borrowed autotool patches from debian
   src = fetchFromGitHub {
     owner = "naggety";
     repo = "picotts";
-    rev = "e3ba46009ee868911fa0b53db672a55f9cc13b1c";
-    sha256 = "0k3m7vh1ak9gmxd83x29cvhzfkybgz5hnlhd9xj19l1bjyx84s8v";
+    rev = "21089d223e177ba3cb7e385db8613a093dff74b5";
+    hash = "sha256-NmmYa3mVUSMsLC1blFAET3zLY66anGY2ff6ZQ424h1s=";
   };
 
+  patches = [
+    # upstream PR: https://github.com/ihuguet/picotts/pull/14
+    ./fix-compilation-darwin.patch
+  ];
+
   postPatch = ''
     cd pico
   '';
@@ -29,7 +34,7 @@ stdenv.mkDerivation {
   meta = {
     description = "Text-to-speech engine";
     homepage = "https://android.googlesource.com/platform/external/svox";
-    platforms = lib.platforms.linux;
+    platforms = lib.platforms.unix;
     license = lib.licenses.asl20;
     maintainers = [ ];
     mainProgram = "pico2wave";

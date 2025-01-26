From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] Fix building on aarch64-linux
Date: Sun, 26 Jan 2025 18:30:29 +0000
Message-ID: <377059.patch.076c670e2f7d@nixpkgs.nixlore.dev>
In-Reply-To: <377059@nixpkgs.nixlore.dev>
References: <377059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377059/commits/076c670e2f7d8865ed40949dbf4ea7b653e6e284
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/to/torzu/fix-aarch64-linux-build.patch | 14 ++++++++++++++
 pkgs/by-name/to/torzu/package.nix                  |  6 ++----
 2 files changed, 16 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/by-name/to/torzu/fix-aarch64-linux-build.patch

diff --git a/pkgs/by-name/to/torzu/fix-aarch64-linux-build.patch b/pkgs/by-name/to/torzu/fix-aarch64-linux-build.patch
new file mode 100644
index 000000000000..11d4a0a4ea2d
--- /dev/null
+++ b/pkgs/by-name/to/torzu/fix-aarch64-linux-build.patch
@@ -0,0 +1,14 @@
+diff --git a/src/video_core/host1x/vic.cpp b/src/video_core/host1x/vic.cpp
+index 3ad56bb80..57e6adbf8 100644
+--- a/src/video_core/host1x/vic.cpp
++++ b/src/video_core/host1x/vic.cpp
+@@ -13,7 +13,8 @@
+ #endif
+ #elif defined(ARCHITECTURE_arm64)
+ #pragma GCC diagnostic push
+-#pragma GCC diagnostic ignored "-Wimplicit-int-conversion"
++#pragma GCC diagnostic ignored "-Wconversion"
++#pragma GCC diagnostic ignored "-Wshadow"
+ #include <sse2neon.h>
+ #pragma GCC diagnostic pop
+ #endif
diff --git a/pkgs/by-name/to/torzu/package.nix b/pkgs/by-name/to/torzu/package.nix
index 630edceb8122..e51be62e37d4 100644
--- a/pkgs/by-name/to/torzu/package.nix
+++ b/pkgs/by-name/to/torzu/package.nix
@@ -98,6 +98,8 @@ stdenv.mkDerivation (finalAttrs: {
     ./fix-udp-protocol.patch
     # Use specific boost::asio includes and update to modern io_context
     ./fix-udp-client.patch
+    # Updates suppressed diagnostics
+    ./fix-aarch64-linux-build.patch
   ];
 
   nativeBuildInputs = [
@@ -215,10 +217,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://notabug.org/litucks/torzu";
     mainProgram = "yuzu";
     platforms = lib.platforms.linux;
-    badPlatforms = [
-      # Several conversion errors, probably caused by the update to GCC 14
-      "aarch64-linux"
-    ];
     maintainers = with lib.maintainers; [ liberodark ];
     license = with lib.licenses; [
       gpl3Plus

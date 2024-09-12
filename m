From: "Reno Dakota" <170618376+paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] picocom: support aarch64 darwin high baud rate
Date: Thu, 12 Sep 2024 04:00:33 +0000
Message-ID: <341287.patch.0c17f4283a18@nixpkgs.nixlore.dev>
In-Reply-To: <341287@nixpkgs.nixlore.dev>
References: <341287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341287/commits/0c17f4283a18c87c49fa0648941f05f1ee90454b
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/npat-efault/picocom/commit/f806bf28266cccdb75ba89d754de8d8fa64c612.patch

enable custom baud rate code when `__arm64__` is defined for
`TARGET_OS_MAC`
---
 .../picocom/aarch64-darwin-high-baud.patch    | 23 +++++++++++++++++++
 pkgs/tools/misc/picocom/default.nix           |  6 +++++
 2 files changed, 29 insertions(+)
 create mode 100644 pkgs/tools/misc/picocom/aarch64-darwin-high-baud.patch

diff --git a/pkgs/tools/misc/picocom/aarch64-darwin-high-baud.patch b/pkgs/tools/misc/picocom/aarch64-darwin-high-baud.patch
new file mode 100644
index 000000000000..d5adb90470f1
--- /dev/null
+++ b/pkgs/tools/misc/picocom/aarch64-darwin-high-baud.patch
@@ -0,0 +1,23 @@
+From f806bf28266cccdb75ba89d754de8d8fa64c6127 Mon Sep 17 00:00:00 2001
+From: Jack Ma <jack@radxa.com>
+Date: Thu, 16 Dec 2021 14:14:52 +0800
+Subject: [PATCH] macOS: support high baud rate on Apple arm64 processor
+
+Signed-off-by: Jack Ma <jack@radxa.com>
+---
+ custbaud.h | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/custbaud.h b/custbaud.h
+index c1734ce..6a3fd86 100644
+--- a/custbaud.h
++++ b/custbaud.h
+@@ -58,7 +58,7 @@
+ #elif TARGET_OS_IPHONE
+ /* Do not enable by default for iOS until it has been tested */
+ #elif TARGET_OS_MAC
+-#if defined (__i386__) || defined (__x86_64__)
++#if defined (__i386__) || defined (__x86_64__) || defined (__arm64__)
+ /* Enable by-default for Intel Mac, macOS / OSX >= 10.4 (Tiger) */
+ #ifndef USE_CUSTOM_BAUD
+ #define USE_CUSTOM_BAUD
diff --git a/pkgs/tools/misc/picocom/default.nix b/pkgs/tools/misc/picocom/default.nix
index d8422e3679fd..10dc763b524e 100644
--- a/pkgs/tools/misc/picocom/default.nix
+++ b/pkgs/tools/misc/picocom/default.nix
@@ -18,6 +18,12 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-cs2bxqZfTbnY5d+VJ257C5hssaFvYup3tBKz68ROnAo=";
   };
 
+  patches = [
+    # support high baud rates on Apple arm64 processor
+    # https://github.com/npat-efault/picocom/pull/129
+    ./aarch64-darwin-high-baud.patch
+  ];
+
   postPatch = ''
     substituteInPlace Makefile \
       --replace '.picocom_history' '.cache/picocom_history'

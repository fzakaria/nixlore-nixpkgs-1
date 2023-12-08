From: "toonn" <toonn@toonn.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/12] darwin."10.13.6".xnu: Implement missing availability platform
Date: Fri, 08 Dec 2023 22:31:21 +0000
Message-ID: <273016.patch.f8f12323af37@nixpkgs.nixlore.dev>
In-Reply-To: <273016@nixpkgs.nixlore.dev>
References: <273016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273016/commits/f8f12323af37f328506317c2787aa0593a6380cf
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `bridgeos(x)` platform function isn't defined in Apple's XNU but it
is used in Security, so we implement it here.
---
 ...lement-missing-availability-platform.patch | 24 +++++++++++++++++++
 .../apple-source-releases/xnu/10.13.6.nix     |  5 +++-
 2 files changed, 28 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/os-specific/darwin/apple-source-releases/xnu/0001-Implement-missing-availability-platform.patch

diff --git a/pkgs/os-specific/darwin/apple-source-releases/xnu/0001-Implement-missing-availability-platform.patch b/pkgs/os-specific/darwin/apple-source-releases/xnu/0001-Implement-missing-availability-platform.patch
new file mode 100644
index 000000000000..da23f5c8f1a5
--- /dev/null
+++ b/pkgs/os-specific/darwin/apple-source-releases/xnu/0001-Implement-missing-availability-platform.patch
@@ -0,0 +1,24 @@
+From 0fdd7beac9dd2f47e5c8b4aa555f97c532c6e6ed Mon Sep 17 00:00:00 2001
+From: toonn <toonn@toonn.io>
+Date: Mon, 23 Aug 2021 13:55:48 +0200
+Subject: [PATCH 2/2] Implement missing availability platform
+
+---
+ EXTERNAL_HEADERS/AvailabilityInternal.h | 1 +
+ 1 file changed, 1 insertion(+)
+
+diff --git a/EXTERNAL_HEADERS/AvailabilityInternal.h b/EXTERNAL_HEADERS/AvailabilityInternal.h
+index 8663cae..3c27779 100644
+--- a/EXTERNAL_HEADERS/AvailabilityInternal.h
++++ b/EXTERNAL_HEADERS/AvailabilityInternal.h
+@@ -23459,6 +23459,7 @@
+ #define __API_AVAILABLE_PLATFORM_ios(x) ios,introduced=x
+ #define __API_AVAILABLE_PLATFORM_watchos(x) watchos,introduced=x
+ #define __API_AVAILABLE_PLATFORM_tvos(x) tvos,introduced=x
++#define __API_AVAILABLE_PLATFORM_bridgeos(x) bridgeos,introduced=x
+ 
+ #define __API_A(x) __attribute__((availability(__API_AVAILABLE_PLATFORM_##x)))
+ #define __API_AVAILABLE1(x) __API_A(x)
+-- 
+2.17.2 (Apple Git-113)
+
diff --git a/pkgs/os-specific/darwin/apple-source-releases/xnu/10.13.6.nix b/pkgs/os-specific/darwin/apple-source-releases/xnu/10.13.6.nix
index 5d2c7398f525..0e3fd319d893 100644
--- a/pkgs/os-specific/darwin/apple-source-releases/xnu/10.13.6.nix
+++ b/pkgs/os-specific/darwin/apple-source-releases/xnu/10.13.6.nix
@@ -12,7 +12,10 @@ appleDerivation' (if headersOnly then stdenvNoCC else stdenv) (
 
   nativeBuildInputs = [ bootstrap_cmds bison flex gnum4 unifdef perl python3 ];
 
-  patches = lib.optionals stdenv.isx86_64 [ ./python3.patch ];
+  patches = lib.optionals stdenv.isx86_64 [
+    ./python3.patch
+    ./0001-Implement-missing-availability-platform.patch
+  ];
 
   postPatch = ''
     substituteInPlace Makefile \

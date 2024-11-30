From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 050/100] librist: fix build for musl
Date: Sat, 30 Nov 2024 14:17:57 +0000
Message-ID: <360437.patch.c81f064ea855@nixpkgs.nixlore.dev>
In-Reply-To: <360437@nixpkgs.nixlore.dev>
References: <360437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360437/commits/c81f064ea85563403b71d3facf11170daa3efb0c
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 01fe6fb38d5d50180e322fab5d7bab6f4e764c1e)
(cherry picked from commit 055e7024008f7e39444dcd8af2880c04668b6d8d)
---
 pkgs/by-name/li/librist/musl.patch  | 16 ++++++++++++++++
 pkgs/by-name/li/librist/package.nix |  2 ++
 2 files changed, 18 insertions(+)
 create mode 100644 pkgs/by-name/li/librist/musl.patch

diff --git a/pkgs/by-name/li/librist/musl.patch b/pkgs/by-name/li/librist/musl.patch
new file mode 100644
index 000000000000..95f432549777
--- /dev/null
+++ b/pkgs/by-name/li/librist/musl.patch
@@ -0,0 +1,16 @@
+diff --git a/test/rist/unit/srp_examples.c b/test/rist/unit/srp_examples.c
+index 1c5193d..6f835b5 100644
+--- a/test/rist/unit/srp_examples.c
++++ b/test/rist/unit/srp_examples.c
+@@ -16,6 +16,11 @@
+ #define DEBUG_USE_EXAMPLE_CONSTANTS 1
+ 
+ #if HAVE_MBEDTLS
++// musl's sched.h includes a prototype for calloc, so we need to make
++// sure it's already been included before we redefine it to something
++// that won't expand to a valid prototype.
++#include <sched.h>
++
+ #define malloc(size) _test_malloc(size, __FILE__, __LINE__)
+ #define calloc(num, size) _test_calloc(num, size, __FILE__, __LINE__)
+ #define free(obj) _test_free(obj, __FILE__, __LINE__)
diff --git a/pkgs/by-name/li/librist/package.nix b/pkgs/by-name/li/librist/package.nix
index 788e75eafdda..97fbece7aa27 100644
--- a/pkgs/by-name/li/librist/package.nix
+++ b/pkgs/by-name/li/librist/package.nix
@@ -24,6 +24,8 @@ stdenv.mkDerivation rec {
   patches = [
     # https://github.com/NixOS/nixpkgs/pull/257020
     ./darwin.patch
+    # https://code.videolan.org/rist/librist/-/merge_requests/257
+    ./musl.patch
   ];
 
   nativeBuildInputs = [

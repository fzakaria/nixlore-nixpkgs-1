From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libajantv2: fix build for musl
Date: Fri, 03 Jan 2025 11:26:42 +0000
Message-ID: <370562.patch.0d6a439f7e97@nixpkgs.nixlore.dev>
In-Reply-To: <370562@nixpkgs.nixlore.dev>
References: <370562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370562/commits/0d6a439f7e9718c3cf5bbfbdf7ef89589c326535
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libajantv2/musl.patch  | 32 ++++++++++++++++++++++++++
 pkgs/by-name/li/libajantv2/package.nix |  1 +
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/by-name/li/libajantv2/musl.patch

diff --git a/pkgs/by-name/li/libajantv2/musl.patch b/pkgs/by-name/li/libajantv2/musl.patch
new file mode 100644
index 000000000000..d27e9b7495da
--- /dev/null
+++ b/pkgs/by-name/li/libajantv2/musl.patch
@@ -0,0 +1,32 @@
+From 6b27c75125f2b2c66d5d6dd8d35569260ac72f17 Mon Sep 17 00:00:00 2001
+From: Alyssa Ross <hi@alyssa.is>
+Date: Fri, 3 Jan 2025 12:21:28 +0100
+Subject: [PATCH] Don't use non-standard ACCESSPERMS macro
+
+This macro is non-standard, and is not defined by e.g. musl libc.
+It's just a define for 0777, so just use that instead.
+
+Link: https://github.com/aja-video/libajantv2/pull/42
+---
+ ajabase/test/main.cpp | 4 ++--
+ 1 file changed, 2 insertions(+), 2 deletions(-)
+
+diff --git a/ajabase/test/main.cpp b/ajabase/test/main.cpp
+index 78196446..e18b10a3 100644
+--- a/ajabase/test/main.cpp
++++ b/ajabase/test/main.cpp
+@@ -1951,9 +1951,9 @@ TEST_SUITE("file" * doctest::description("functions in ajabase/system/file_io.h"
+ 				_mkdir(tempDir.c_str());
+ 				_getcwd(cwdBuf, AJA_MAX_PATH);
+ 	#else
+-				if (mkdir(tempDir.c_str(), ACCESSPERMS) == 0)
++				if (mkdir(tempDir.c_str(), 0777) == 0)
+ 				{
+-					chmod(tempDir.c_str(), ACCESSPERMS);
++					chmod(tempDir.c_str(), 0777);
+ 				}
+ 				char* result = getcwd(cwdBuf, AJA_MAX_PATH);
+ 				AJA_UNUSED(result);
+-- 
+2.47.0
+
diff --git a/pkgs/by-name/li/libajantv2/package.nix b/pkgs/by-name/li/libajantv2/package.nix
index 781166e6002f..ef582206401e 100644
--- a/pkgs/by-name/li/libajantv2/package.nix
+++ b/pkgs/by-name/li/libajantv2/package.nix
@@ -23,6 +23,7 @@ stdenv.mkDerivation rec {
   patches = [
     ./use-system-mbedtls.patch
     ./device-info-list.patch
+    ./musl.patch
   ];
 
   outputs = [

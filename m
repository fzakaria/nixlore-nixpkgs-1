From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jq: backport patch for GHSA-f946-j5j2-4w5m
Date: Wed, 02 Jul 2025 12:28:16 +0000
Message-ID: <421774.patch.821a4869fe2c@nixpkgs.nixlore.dev>
In-Reply-To: <421774@nixpkgs.nixlore.dev>
References: <421774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421774/commits/821a4869fe2c2588598516ca49f5cf6d1cbc9dd8
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GHSA-f946-j5j2-4w5m (no CVE identifier)
https://github.com/jqlang/jq/commit/5e159b34b179417e3e0404108190a2ac7d65611c

CVE-2025-49014 only relevant to 1.8.0 so not included but mentioned for posterity
---
 ...-overflow-by-limit-regex-parse-depth.patch | 45 +++++++++++++++++++
 pkgs/by-name/jq/jq/package.nix                |  7 +++
 2 files changed, 52 insertions(+)
 create mode 100644 pkgs/by-name/jq/jq/0006-Fix-GHSA-f946-j5j2-4w5m-stack-overflow-by-limit-regex-parse-depth.patch

diff --git a/pkgs/by-name/jq/jq/0006-Fix-GHSA-f946-j5j2-4w5m-stack-overflow-by-limit-regex-parse-depth.patch b/pkgs/by-name/jq/jq/0006-Fix-GHSA-f946-j5j2-4w5m-stack-overflow-by-limit-regex-parse-depth.patch
new file mode 100644
index 000000000000..1e862fb1b8df
--- /dev/null
+++ b/pkgs/by-name/jq/jq/0006-Fix-GHSA-f946-j5j2-4w5m-stack-overflow-by-limit-regex-parse-depth.patch
@@ -0,0 +1,45 @@
+From 5e159b34b179417e3e0404108190a2ac7d65611c Mon Sep 17 00:00:00 2001
+From: Mattias Wadman <mattias.wadman@gmail.com>
+Date: Tue, 24 Jun 2025 15:39:40 +0200
+Subject: [PATCH] Fix GHSA-f946-j5j2-4w5m stack-overflow by limit regex parse
+ depth
+
+Was detect by AFL build but it's unsure if possible to trigger in non-fuzz build.
+
+Oniguruma has a default limit of 4096 but this is not be low enough to
+protect from stack-overflows in some builds like with AFL where it seems
+to use more stack space. A limit of 1024 should be enough usage-wise
+and also give more margin.
+---
+ src/main.c | 11 +++++++++++
+ 1 file changed, 11 insertions(+)
+
+diff --git a/src/main.c b/src/main.c
+index a316f63c0c..90f5f2afdb 100644
+--- a/src/main.c
++++ b/src/main.c
+@@ -21,6 +21,10 @@
+ extern void jv_tsd_dtoa_ctx_init();
+ #endif
+ 
++#ifdef HAVE_LIBONIG
++#include <oniguruma.h>
++#endif
++
+ #if !defined(HAVE_ISATTY) && defined(HAVE__ISATTY)
+ #undef isatty
+ #define isatty _isatty
+@@ -298,6 +302,13 @@ int main(int argc, char* argv[]) {
+   (void) setlocale(LC_ALL, "");
+ #endif
+ 
++#ifdef HAVE_LIBONIG
++  // use a lower regex parse depth limit than the default (4096) to protect
++  // from stack-overflows
++  // https://github.com/jqlang/jq/security/advisories/GHSA-f946-j5j2-4w5m
++  onig_set_parse_depth_limit(1024);
++#endif
++
+ #ifdef __OpenBSD__
+   if (pledge("stdio rpath", NULL) == -1) {
+     perror("pledge");
diff --git a/pkgs/by-name/jq/jq/package.nix b/pkgs/by-name/jq/jq/package.nix
index 8e6928be7fbb..20c1937ba3ad 100644
--- a/pkgs/by-name/jq/jq/package.nix
+++ b/pkgs/by-name/jq/jq/package.nix
@@ -49,6 +49,13 @@ stdenv.mkDerivation rec {
     # Improve-performance-of-repeating-strings is only a partial fix
     # https://github.com/jqlang/jq/commit/c6e041699d8cd31b97375a2596217aff2cfca85b
     ./0005-Fix-heap-buffer-overflow-when-formatting-an-empty-st.patch
+
+    # CVE-2025-49014 only relevant to 1.8.0, added for posterity
+    # https://github.com/jqlang/jq/commit/499c91bca9d4d027833bc62787d1bb075c03680e
+
+    # GHSA-f946-j5j2-4w5m (no CVE identifier)
+    # https://github.com/jqlang/jq/commit/5e159b34b179417e3e0404108190a2ac7d65611c
+    ./0006-Fix-GHSA-f946-j5j2-4w5m-stack-overflow-by-limit-regex-parse-depth.patch
   ];
 
   # https://github.com/jqlang/jq/issues/2871

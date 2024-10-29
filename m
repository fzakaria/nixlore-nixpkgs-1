From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/35] darwin.text_cmds: remove code for macOS < 11
Date: Tue, 29 Oct 2024 15:26:06 +0000
Message-ID: <352129.patch.377c3ff76b3f@nixpkgs.nixlore.dev>
In-Reply-To: <352129@nixpkgs.nixlore.dev>
References: <352129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352129/commits/377c3ff76b3f7d24220d530646afc6928d4152b1
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../text_cmds/meson.build.in                  |  5 +-
 .../text_cmds/package.nix                     | 22 ++------
 ...ability-check-for-__collate_lookup_l.patch | 54 -------------------
 3 files changed, 5 insertions(+), 76 deletions(-)
 delete mode 100644 pkgs/os-specific/darwin/apple-source-releases/text_cmds/patches/0001-Use-availability-check-for-__collate_lookup_l.patch

diff --git a/pkgs/os-specific/darwin/apple-source-releases/text_cmds/meson.build.in b/pkgs/os-specific/darwin/apple-source-releases/text_cmds/meson.build.in
index 6f89b31236b4..c77ea6ef4ffe 100644
--- a/pkgs/os-specific/darwin/apple-source-releases/text_cmds/meson.build.in
+++ b/pkgs/os-specific/darwin/apple-source-releases/text_cmds/meson.build.in
@@ -18,7 +18,6 @@ fs = import('fs')
 cc = meson.get_compiler('c')
 
 bzip2 = dependency('bzip2')
-libbsd = dependency('libbsd-overlay', required : false)
 libmd = dependency('libmd')
 libresolv = cc.find_library('resolv')
 libutil = cc.find_library('util')
@@ -81,7 +80,6 @@ install_man('cat/cat.1')
 
 executable(
     'col',
-    dependencies : [ libbsd ],
     install : true,
     sources : [
         'col/col.c',
@@ -316,7 +314,7 @@ executable(
 
 executable(
     'split',
-    dependencies : [ libbsd, libutil ],
+    dependencies : [ libutil ],
     install : true,
     sources : [ 'split/split.c' ],
 )
@@ -366,7 +364,6 @@ executable(
 
 executable(
     'uniq',
-    dependencies : [ libbsd ],
     install : true,
     sources : [ 'uniq/uniq.c' ],
 )
diff --git a/pkgs/os-specific/darwin/apple-source-releases/text_cmds/package.nix b/pkgs/os-specific/darwin/apple-source-releases/text_cmds/package.nix
index e97ca8081b75..95867cad1186 100644
--- a/pkgs/os-specific/darwin/apple-source-releases/text_cmds/package.nix
+++ b/pkgs/os-specific/darwin/apple-source-releases/text_cmds/package.nix
@@ -1,10 +1,8 @@
 {
   lib,
   apple-sdk,
-  apple-sdk_11,
   apple-sdk_13,
   bzip2,
-  libbsd,
   libmd,
   libresolv,
   libutil,
@@ -22,11 +20,9 @@ let
   Libc = apple-sdk.sourceRelease "Libc";
   Libc_13 = apple-sdk_13.sourceRelease "Libc";
 
-  # The 10.12 SDK doesn’t have the files needed in the same places or possibly at all.
-  # Just use the 11.0 SDK to make things easier.
-  CommonCrypto = apple-sdk_11.sourceRelease "CommonCrypto";
-  libplatform = apple-sdk_11.sourceRelease "libplatform";
-  xnu = apple-sdk_11.sourceRelease "xnu";
+  CommonCrypto = apple-sdk.sourceRelease "CommonCrypto";
+  libplatform = apple-sdk.sourceRelease "libplatform";
+  xnu = apple-sdk.sourceRelease "xnu";
 
   privateHeaders = stdenvNoCC.mkDerivation {
     name = "text_cmds-deps-private-headers";
@@ -40,12 +36,6 @@ let
         '${xnu}/libkern/os/base_private.h'
       install -D -t "$out/include/CommonCrypto" \
         '${CommonCrypto}/include/Private/CommonDigestSPI.h'
-
-      # Prevent an error when using the old availability headers from the 10.12 SDK.
-      substituteInPlace "$out/include/CommonCrypto/CommonDigestSPI.h" \
-        --replace-fail 'API_DEPRECATED(CC_DIGEST_DEPRECATION_WARNING, macos(10.4, 10.13), ios(5.0, 11.0))' "" \
-        --replace-fail 'API_DEPRECATED(CC_DIGEST_DEPRECATION_WARNING, macos(10.4, 10.15), ios(5.0, 13.0))' ""
-      touch "$out/include/CrashReporterClient.h" # Needed by older SDK `os/assumes.h`
     '';
   };
 in
@@ -59,10 +49,6 @@ mkAppleDerivation {
 
   xcodeHash = "sha256-dZ+yJyfflhmUyx3gitRXC115QxS87SGC4/HjMa199Ts=";
 
-  patches = lib.optionals (lib.versionOlder (lib.getVersion apple-sdk) "11.0") [
-    ./patches/0001-Use-availability-check-for-__collate_lookup_l.patch
-  ];
-
   postPatch =
     ''
       # Improve compatiblity with libmd in nixpkgs.
@@ -102,7 +88,7 @@ mkAppleDerivation {
     ncurses
     xz
     zlib
-  ] ++ lib.optionals (lib.versionOlder (lib.getVersion apple-sdk) "11.0") [ libbsd ];
+  ];
 
   postInstall = ''
     # Patch the shebangs to use `sh` from shell_cmds.
diff --git a/pkgs/os-specific/darwin/apple-source-releases/text_cmds/patches/0001-Use-availability-check-for-__collate_lookup_l.patch b/pkgs/os-specific/darwin/apple-source-releases/text_cmds/patches/0001-Use-availability-check-for-__collate_lookup_l.patch
deleted file mode 100644
index 55d24e5e27e6..000000000000
--- a/pkgs/os-specific/darwin/apple-source-releases/text_cmds/patches/0001-Use-availability-check-for-__collate_lookup_l.patch
+++ /dev/null
@@ -1,54 +0,0 @@
-From 11ad41c2d3af88b5cf85d4bc2f5388b65e5ff347 Mon Sep 17 00:00:00 2001
-From: Randy Eckenrode <randy@largeandhighquality.com>
-Date: Mon, 16 Sep 2024 12:42:59 -0400
-Subject: [PATCH] Use availability check for __collate_lookup_l
-
----
- tr/str.c | 17 +++++++++++++++--
- 1 file changed, 15 insertions(+), 2 deletions(-)
-
-diff --git a/tr/str.c b/tr/str.c
-index 6a79df2..8226abe 100644
---- a/tr/str.c
-+++ b/tr/str.c
-@@ -69,6 +69,7 @@ static void	genseq(STR *);
-  * Using libc internal function __collate_lookup_l for character
-  * equivalence
-  */
-+void __collate_lookup(const __darwin_wchar_t *, int *, int *, int *);
- void __collate_lookup_l(const __darwin_wchar_t *, int *, int *, int *,
- locale_t);
- /*
-@@ -255,7 +256,13 @@ genequiv(STR *s)
-      */
-     int tprim, tsec;
-     int len;
--    __collate_lookup_l(s->equiv, &len, &tprim, &tsec, LC_GLOBAL_LOCALE);
-+    if (__builtin_available(macOS 11.0, *)) {
-+        __collate_lookup_l(s->equiv, &len, &tprim, &tsec, LC_GLOBAL_LOCALE);
-+    } else {
-+        locale_t old = uselocale(LC_GLOBAL_LOCALE);
-+        __collate_lookup(s->equiv, &len, &tprim, &tsec);
-+        uselocale(old);
-+    }
-     
-     if (tprim != -1) {
-         for (p = 1, i = 1; i < NCHARS_SB; i++) {
-@@ -270,7 +277,13 @@ genequiv(STR *s)
-                  * perform lookup of primary weight and fill cache
-                  */
-                 int csec;
--                __collate_lookup_l((__darwin_wchar_t *)&i, &len, &cprim, &csec, LC_GLOBAL_LOCALE);
-+                if (__builtin_available(macOS 11.0, *)) {
-+                    __collate_lookup_l((__darwin_wchar_t *)&i, &len, &cprim, &csec, LC_GLOBAL_LOCALE);
-+                } else {
-+                    locale_t old = uselocale(LC_GLOBAL_LOCALE);
-+                    __collate_lookup((__darwin_wchar_t *)&i, &len, &cprim, &csec);
-+                    uselocale(old);
-+                }
-                 collation_weight_cache[i] = cprim;
-             }
-             
--- 
-2.46.0
-

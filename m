From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] curlMinimal: 8.13.0 -> 8.14.0
Date: Fri, 30 May 2025 16:58:18 +0000
Message-ID: <412418.patch.ca1295d0d7d0@nixpkgs.nixlore.dev>
In-Reply-To: <412418@nixpkgs.nixlore.dev>
References: <412418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412418/commits/ca1295d0d7d0c3336ff531f812b1c847748f9fae
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/curl/curl/releases/tag/curl-8_14_0
https://curl.se/ch/8.14.0.html
https://daniel.haxx.se/blog/2025/05/28/curl-8-14-0/

`openssl` is executed during checkPhase to generate certificate in
`genserv.pl`. Seems like it was required since 8.13.0, but it started
failing tests since 8.14.0 with commit
https://github.com/curl/curl/commit/3d4e4a18740585c01c1314fbca849e47229461e6

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
(cherry picked from commit a6bd2d6bcbf7e9bdc0451e58b9c89397af74a979)
---
 ...x-stream-window-size-after-unpausing.patch | 155 -------------
 .../curlMinimal/fix-add_handle-resizing.patch | 209 ++++++++++++++++++
 pkgs/by-name/cu/curlMinimal/package.nix       |  39 ++--
 3 files changed, 222 insertions(+), 181 deletions(-)
 delete mode 100644 pkgs/by-name/cu/curlMinimal/0001-http2-fix-stream-window-size-after-unpausing.patch
 create mode 100644 pkgs/by-name/cu/curlMinimal/fix-add_handle-resizing.patch

diff --git a/pkgs/by-name/cu/curlMinimal/0001-http2-fix-stream-window-size-after-unpausing.patch b/pkgs/by-name/cu/curlMinimal/0001-http2-fix-stream-window-size-after-unpausing.patch
deleted file mode 100644
index 8960f617d3f1..000000000000
--- a/pkgs/by-name/cu/curlMinimal/0001-http2-fix-stream-window-size-after-unpausing.patch
+++ /dev/null
@@ -1,155 +0,0 @@
-From 5fbd78eb2dc4afbd8884e8eed27147fc3d4318f6 Mon Sep 17 00:00:00 2001
-From: Stefan Eissing <stefan@eissing.org>
-Date: Fri, 4 Apr 2025 10:43:13 +0200
-Subject: [PATCH] http2: fix stream window size after unpausing
-
-When pausing a HTTP/2 transfer, the stream's local window size
-is reduced to 0 to prevent the server from sending further data
-which curl cannot write out to the application.
-
-When unpausing again, the stream's window size was not correctly
-increased again. The attempt to trigger a window update was
-ignored by nghttp2, the server never received it and the transfer
-stalled.
-
-Add a debug feature to allow use of small window sizes which
-reproduces this bug in test_02_21.
-
-Fixes #16955
-Closes #16960
----
- docs/libcurl/libcurl-env-dbg.md |  5 +++++
- lib/http2.c                     | 31 +++++++++++++++++++++++++++++++
- tests/http/test_02_download.py  | 27 +++++++++++++++++++++++++--
- 3 files changed, 61 insertions(+), 2 deletions(-)
-
-diff --git a/docs/libcurl/libcurl-env-dbg.md b/docs/libcurl/libcurl-env-dbg.md
-index 471533625f6b..60c887bfd5a9 100644
---- a/docs/libcurl/libcurl-env-dbg.md
-+++ b/docs/libcurl/libcurl-env-dbg.md
-@@ -147,3 +147,8 @@ Make a blocking, graceful shutdown of all remaining connections when
- a multi handle is destroyed. This implicitly triggers for easy handles
- that are run via easy_perform. The value of the environment variable
- gives the shutdown timeout in milliseconds.
-+
-+## `CURL_H2_STREAM_WIN_MAX`
-+
-+Set to a positive 32-bit number to override the HTTP/2 stream window's
-+default of 10MB. Used in testing to verify correct window update handling.
-diff --git a/lib/http2.c b/lib/http2.c
-index 88fbcceb7135..a1221dcc51de 100644
---- a/lib/http2.c
-+++ b/lib/http2.c
-@@ -44,6 +44,7 @@
- #include "connect.h"
- #include "rand.h"
- #include "strdup.h"
-+#include "strparse.h"
- #include "transfer.h"
- #include "dynbuf.h"
- #include "headers.h"
-@@ -141,6 +142,9 @@ struct cf_h2_ctx {
-   uint32_t goaway_error;        /* goaway error code from server */
-   int32_t remote_max_sid;       /* max id processed by server */
-   int32_t local_max_sid;        /* max id processed by us */
-+#ifdef DEBUGBUILD
-+  int32_t stream_win_max;       /* max h2 stream window size */
-+#endif
-   BIT(initialized);
-   BIT(via_h1_upgrade);
-   BIT(conn_closed);
-@@ -166,6 +170,18 @@ static void cf_h2_ctx_init(struct cf_h2_ctx *ctx, bool via_h1_upgrade)
-   Curl_hash_offt_init(&ctx->streams, 63, h2_stream_hash_free);
-   ctx->remote_max_sid = 2147483647;
-   ctx->via_h1_upgrade = via_h1_upgrade;
-+#ifdef DEBUGBUILD
-+  {
-+    const char *p = getenv("CURL_H2_STREAM_WIN_MAX");
-+
-+    ctx->stream_win_max = H2_STREAM_WINDOW_SIZE_MAX;
-+    if(p) {
-+      curl_off_t l;
-+      if(!Curl_str_number(&p, &l, INT_MAX))
-+        ctx->stream_win_max = (int32_t)l;
-+    }
-+  }
-+#endif
-   ctx->initialized = TRUE;
- }
- 
-@@ -285,7 +301,15 @@ static int32_t cf_h2_get_desired_local_win(struct Curl_cfilter *cf,
-      * This gets less precise the higher the latency. */
-     return (int32_t)data->set.max_recv_speed;
-   }
-+#ifdef DEBUGBUILD
-+  else {
-+    struct cf_h2_ctx *ctx = cf->ctx;
-+    CURL_TRC_CF(data, cf, "stream_win_max=%d", ctx->stream_win_max);
-+    return ctx->stream_win_max;
-+  }
-+#else
-   return H2_STREAM_WINDOW_SIZE_MAX;
-+#endif
- }
- 
- static CURLcode cf_h2_update_local_win(struct Curl_cfilter *cf,
-@@ -302,6 +326,13 @@ static CURLcode cf_h2_update_local_win(struct Curl_cfilter *cf,
-     int32_t wsize = nghttp2_session_get_stream_effective_local_window_size(
-                       ctx->h2, stream->id);
-     if(dwsize > wsize) {
-+      rv = nghttp2_session_set_local_window_size(ctx->h2, NGHTTP2_FLAG_NONE,
-+                                                 stream->id, dwsize);
-+      if(rv) {
-+        failf(data, "[%d] nghttp2 set_local_window_size(%d) failed: "
-+              "%s(%d)", stream->id, dwsize, nghttp2_strerror(rv), rv);
-+        return CURLE_HTTP2;
-+      }
-       rv = nghttp2_submit_window_update(ctx->h2, NGHTTP2_FLAG_NONE,
-                                         stream->id, dwsize - wsize);
-       if(rv) {
-diff --git a/tests/http/test_02_download.py b/tests/http/test_02_download.py
-index 4b9ae3caefab..b55f022338ad 100644
---- a/tests/http/test_02_download.py
-+++ b/tests/http/test_02_download.py
-@@ -313,9 +313,9 @@ def test_02_20_h2_small_frames(self, env: Env, httpd):
-         assert httpd.stop()
-         assert httpd.start()
- 
--    # download via lib client, 1 at a time, pause/resume at different offsets
-+    # download serial via lib client, pause/resume at different offsets
-     @pytest.mark.parametrize("pause_offset", [0, 10*1024, 100*1023, 640000])
--    @pytest.mark.parametrize("proto", ['http/1.1', 'h2', 'h3'])
-+    @pytest.mark.parametrize("proto", ['http/1.1', 'h3'])
-     def test_02_21_lib_serial(self, env: Env, httpd, nghttpx, proto, pause_offset):
-         if proto == 'h3' and not env.have_h3():
-             pytest.skip("h3 not supported")
-@@ -332,6 +332,29 @@ def test_02_21_lib_serial(self, env: Env, httpd, nghttpx, proto, pause_offset):
-         srcfile = os.path.join(httpd.docs_dir, docname)
-         self.check_downloads(client, srcfile, count)
- 
-+    # h2 download parallel via lib client, pause/resume at different offsets
-+    # debug-override stream window size to reproduce #16955
-+    @pytest.mark.parametrize("pause_offset", [0, 10*1024, 100*1023, 640000])
-+    @pytest.mark.parametrize("swin_max", [0, 10*1024])
-+    def test_02_21_h2_lib_serial(self, env: Env, httpd, pause_offset, swin_max):
-+        proto = 'h2'
-+        count = 2
-+        docname = 'data-10m'
-+        url = f'https://localhost:{env.https_port}/{docname}'
-+        run_env = os.environ.copy()
-+        run_env['CURL_DEBUG'] = 'multi,http/2'
-+        if swin_max > 0:
-+            run_env['CURL_H2_STREAM_WIN_MAX'] = f'{swin_max}'
-+        client = LocalClient(name='hx-download', env=env, run_env=run_env)
-+        if not client.exists():
-+            pytest.skip(f'example client not built: {client.name}')
-+        r = client.run(args=[
-+             '-n', f'{count}', '-P', f'{pause_offset}', '-V', proto, url
-+        ])
-+        r.check_exit_code(0)
-+        srcfile = os.path.join(httpd.docs_dir, docname)
-+        self.check_downloads(client, srcfile, count)
-+
-     # download via lib client, several at a time, pause/resume
-     @pytest.mark.parametrize("pause_offset", [100*1023])
-     @pytest.mark.parametrize("proto", ['http/1.1', 'h2', 'h3'])
diff --git a/pkgs/by-name/cu/curlMinimal/fix-add_handle-resizing.patch b/pkgs/by-name/cu/curlMinimal/fix-add_handle-resizing.patch
new file mode 100644
index 000000000000..4b7e58a8eab3
--- /dev/null
+++ b/pkgs/by-name/cu/curlMinimal/fix-add_handle-resizing.patch
@@ -0,0 +1,209 @@
+From d16ccbd55de80c271fe822f4ba8b6271fd9166ff Mon Sep 17 00:00:00 2001
+From: Stefan Eissing <stefan@eissing.org>
+Date: Wed, 28 May 2025 14:04:31 +0200
+Subject: [PATCH] multi: fix add_handle resizing
+
+Due to someone being stupid, the resizing of the multi's transfer
+table was actually shrinking it. Oh my.
+
+Add test751 to reproduce, add code assertion.
+
+Fixes #17473
+Reported-by: Jeroen Ooms
+Closes #17475
+---
+ lib/multi.c                |  3 +-
+ tests/data/Makefile.am     |  2 +-
+ tests/data/test751         | 33 ++++++++++++++
+ tests/libtest/Makefile.inc |  4 ++
+ tests/libtest/lib751.c     | 92 ++++++++++++++++++++++++++++++++++++++
+ 5 files changed, 132 insertions(+), 2 deletions(-)
+ create mode 100644 tests/data/test751
+ create mode 100644 tests/libtest/lib751.c
+
+diff --git a/lib/multi.c b/lib/multi.c
+index 792b30515d8b..b744e03ae52f 100644
+--- a/lib/multi.c
++++ b/lib/multi.c
+@@ -347,7 +347,8 @@ static CURLMcode multi_xfers_add(struct Curl_multi *multi,
+   if(unused <= min_unused) {
+      /* make it a 64 multiple, since our bitsets frow by that and
+       * small (easy_multi) grows to at least 64 on first resize. */
+-    unsigned int newsize = ((capacity + min_unused) + 63) / 64;
++    unsigned int newsize = (((capacity + min_unused) + 63) / 64) * 64;
++    DEBUGASSERT(newsize > capacity);
+     /* Grow the bitsets first. Should one fail, we do not need
+      * to downsize the already resized ones. The sets continue
+      * to work properly when larger than the table, but not
+diff --git a/tests/data/Makefile.am b/tests/data/Makefile.am
+index e8f9e12be71e..16bb57db8e69 100644
+--- a/tests/data/Makefile.am
++++ b/tests/data/Makefile.am
+@@ -107,7 +107,7 @@ test709 test710 test711 test712 test713 test714 test715 test716 test717 \
+ test718 test719 test720 test721 test722 test723 test724 test725 test726 \
+ test727 test728 test729 test730 test731 test732 test733 test734 test735 \
+ test736 test737 test738 test739 test740 test741 test742 test743 test744 \
+-test745 test746 test747 test748 test749 test750 \
++test745 test746 test747 test748 test749 test750 test751 \
+ \
+ test780 test781 test782 test783 test784 test785 test786 test787 test788 \
+ test789 test790 test791 \
+diff --git a/tests/data/test751 b/tests/data/test751
+new file mode 100644
+index 000000000000..ffc6df512f83
+--- /dev/null
++++ b/tests/data/test751
+@@ -0,0 +1,33 @@
++<testcase>
++<info>
++<keywords>
++MULTI
++</keywords>
++</info>
++<reply>
++<data>
++</data>
++</reply>
++
++# Client-side
++<client>
++<server>
++none
++</server>
++# tool is what to use instead of 'curl'
++<tool>
++lib%TESTNUMBER
++</tool>
++
++<name>
++multi - add many easy handles
++</name>
++<command>
++</command>
++</file>
++</client>
++
++# Verify data after the test has been "shot"
++<verify>
++</verify>
++</testcase>
+diff --git a/tests/libtest/Makefile.inc b/tests/libtest/Makefile.inc
+index faf7eacdf6af..002e7ab5470d 100644
+--- a/tests/libtest/Makefile.inc
++++ b/tests/libtest/Makefile.inc
+@@ -50,6 +50,7 @@ LIBTESTPROGS = libauthretry libntlmconnect libprereq                     \
+  lib659 lib661 lib666 lib667 lib668 \
+  lib670 lib671 lib672 lib673 lib674 lib676 lib677 lib678 lib694 lib695   \
+  lib696 \
++ lib751 \
+  lib1156 \
+  lib1301 \
+  lib1308 \
+@@ -349,6 +350,9 @@ lib695_SOURCES = lib695.c $(SUPPORTFILES)
+ lib696_SOURCES = lib556.c $(SUPPORTFILES) $(WARNLESS)
+ lib696_CPPFLAGS = $(AM_CPPFLAGS) -DLIB696
+ 
++lib751_SOURCES = lib751.c $(SUPPORTFILES) $(TESTUTIL) $(WARNLESS)
++lib751_LDADD = $(TESTUTIL_LIBS)
++
+ lib1301_SOURCES = lib1301.c $(SUPPORTFILES) $(TESTUTIL)
+ lib1301_LDADD = $(TESTUTIL_LIBS)
+ 
+diff --git a/tests/libtest/lib751.c b/tests/libtest/lib751.c
+new file mode 100644
+index 000000000000..ab2f923b959d
+--- /dev/null
++++ b/tests/libtest/lib751.c
+@@ -0,0 +1,92 @@
++/***************************************************************************
++ *                                  _   _ ____  _
++ *  Project                     ___| | | |  _ \| |
++ *                             / __| | | | |_) | |
++ *                            | (__| |_| |  _ <| |___
++ *                             \___|\___/|_| \_\_____|
++ *
++ * Copyright (C) Daniel Stenberg, <daniel@haxx.se>, et al.
++ *
++ * This software is licensed as described in the file COPYING, which
++ * you should have received as part of this distribution. The terms
++ * are also available at https://curl.se/docs/copyright.html.
++ *
++ * You may opt to use, copy, modify, merge, publish, distribute and/or sell
++ * copies of the Software, and permit persons to whom the Software is
++ * furnished to do so, under the terms of the COPYING file.
++ *
++ * This software is distributed on an "AS IS" basis, WITHOUT WARRANTY OF ANY
++ * KIND, either express or implied.
++ *
++ * SPDX-License-Identifier: curl
++ *
++ ***************************************************************************/
++#include "test.h"
++
++#include "testutil.h"
++#include "warnless.h"
++#include "memdebug.h"
++
++#define TEST_HANG_TIMEOUT 60 * 1000
++
++/*
++ * Get a single URL without select().
++ */
++
++CURLcode test(char *URL)
++{
++  CURL *easies[1000];
++  CURLM *m;
++  CURLcode res = CURLE_FAILED_INIT;
++  CURLMcode mres;
++  int i;
++
++  (void)URL;
++  memset(easies, 0, sizeof(easies));
++
++  curl_global_init(CURL_GLOBAL_DEFAULT);
++  m = curl_multi_init();
++  if(!m) {
++    res = CURLE_OUT_OF_MEMORY;
++    goto test_cleanup;
++  }
++
++  for(i = 0; i < 1000; i++) {
++    CURL *e = curl_easy_init();
++    if(!e) {
++      res = CURLE_OUT_OF_MEMORY;
++      goto test_cleanup;
++    }
++    easies[i] = e;
++
++    res = curl_easy_setopt(e, CURLOPT_URL, "https://www.example.com/");
++    if(!res)
++      res = curl_easy_setopt(e, CURLOPT_VERBOSE, 1L);
++    if(res)
++      goto test_cleanup;
++
++    mres = curl_multi_add_handle(m, e);
++    if(mres != CURLM_OK) {
++      printf("MULTI ERROR: %s\n", curl_multi_strerror(mres));
++      res = CURLE_FAILED_INIT;
++      goto test_cleanup;
++    }
++  }
++
++test_cleanup:
++
++  if(res)
++    printf("ERROR: %s\n", curl_easy_strerror(res));
++
++  for(i = 0; i < 1000; i++) {
++    if(easies[i]) {
++      curl_multi_add_handle(m, easies[i]);
++      curl_easy_cleanup(easies[i]);
++      easies[i] = NULL;
++    }
++  }
++  curl_multi_cleanup(m);
++  curl_global_cleanup();
++
++  return res;
++}
diff --git a/pkgs/by-name/cu/curlMinimal/package.nix b/pkgs/by-name/cu/curlMinimal/package.nix
index ec012ab2bb37..f4393335b738 100644
--- a/pkgs/by-name/cu/curlMinimal/package.nix
+++ b/pkgs/by-name/cu/curlMinimal/package.nix
@@ -91,7 +91,7 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "curl";
-  version = "8.13.0";
+  version = "8.14.0";
 
   src = fetchurl {
     urls = [
@@ -100,33 +100,15 @@ stdenv.mkDerivation (finalAttrs: {
         builtins.replaceStrings [ "." ] [ "_" ] finalAttrs.version
       }/curl-${finalAttrs.version}.tar.xz"
     ];
-    hash = "sha256-Sgk5eaPC0C3i+8AFSaMncQB/LngDLG+qXs0vep4VICU=";
+    hash = "sha256-s2NM/FOMcsnGynlO9Mc9f9vRceje4tuDfYOl5FIxACo=";
   };
 
-  patches =
-    [
-      # Backport of https://github.com/curl/curl/commit/5fbd78eb2dc4afbd8884e8eed27147fc3d4318f6
-      ./0001-http2-fix-stream-window-size-after-unpausing.patch
-    ]
-    ++ lib.optionals wolfsslSupport [
-      (fetchpatch {
-        # https://curl.se/docs/CVE-2025-4947.html backported to 8.13. Remove when version is bumped to 8.14.
-        # Note that this works since fetchpatch uses curl, but does not use WolfSSL.
-        name = "curl-CVE-2025-4947.patch";
-        url = "https://github.com/curl/curl/commit/a85f1df4803bbd272905c9e7125.diff";
-        hash = "sha256-z4IYAkg/RylTs1m8tbwI2tVqTCHkIpmkzdFBcRBJmH4=";
-
-        # All the test patches fail to apply (seemingly, they were added for 8.14)
-        includes = [ "lib/vquic/vquic-tls.c" ];
-      })
-      (fetchpatch {
-        # https://curl.se/docs/CVE-2025-5025.html backported to 8.13. Remove when version is bumped to 8.14.
-        # Note that this works since fetchpatch uses curl, but does not use WolfSSL.
-        name = "curl-CVE-2025-5025.patch";
-        url = "https://github.com/curl/curl/commit/e1f65937a96a451292e92313396.diff";
-        hash = "sha256-9k05eDGUA7XT+H4p8H8v0lYXC4cW7W2uvO+z4gLapX4=";
-      })
-    ];
+  patches = [
+    # Backport of https://github.com/curl/curl/commit/d16ccbd55de80c271fe822f4ba8b6271fd9166ff
+    # Fixes a regression introduced in 8.14.0
+    # Remove with 8.14.1
+    ./fix-add_handle-resizing.patch
+  ];
 
   # this could be accomplished by updateAutotoolsGnuConfigScriptsHook, but that causes infinite recursion
   # necessary for FreeBSD code path in configure
@@ -159,6 +141,11 @@ stdenv.mkDerivation (finalAttrs: {
     perl
   ] ++ lib.optionals stdenv.hostPlatform.isOpenBSD [ autoreconfHook ];
 
+  nativeCheckInputs = [
+    # See https://github.com/curl/curl/pull/16928
+    openssl'
+  ];
+
   # Zlib and OpenSSL must be propagated because `libcurl.la' contains
   # "-lz -lssl", which aren't necessary direct build inputs of
   # applications that use Curl.

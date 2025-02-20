From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] pfixtools: move to pkgs/by-name
Date: Thu, 20 Feb 2025 00:17:05 +0000
Message-ID: <383517.patch.f973370df243@nixpkgs.nixlore.dev>
In-Reply-To: <383517@nixpkgs.nixlore.dev>
References: <383517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383517/commits/f973370df243481f0052b4e8cfe8dfd6fc0f8b11
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../0001-Fix-build-with-unbound-1.6.1.patch   | 54 ++++++++++++
 pkgs/by-name/pf/pfixtools/package.nix         | 84 +++++++++++++++++++
 .../0001-Fix-build-with-unbound-1.6.1.patch   | 54 ------------
 pkgs/servers/mail/postfix/pfixtools.nix       | 84 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 5 files changed, 138 insertions(+), 140 deletions(-)
 create mode 100644 pkgs/by-name/pf/pfixtools/0001-Fix-build-with-unbound-1.6.1.patch
 create mode 100644 pkgs/by-name/pf/pfixtools/package.nix
 delete mode 100644 pkgs/servers/mail/postfix/0001-Fix-build-with-unbound-1.6.1.patch
 delete mode 100644 pkgs/servers/mail/postfix/pfixtools.nix

diff --git a/pkgs/by-name/pf/pfixtools/0001-Fix-build-with-unbound-1.6.1.patch b/pkgs/by-name/pf/pfixtools/0001-Fix-build-with-unbound-1.6.1.patch
new file mode 100644
index 000000000000..5de22573ea33
--- /dev/null
+++ b/pkgs/by-name/pf/pfixtools/0001-Fix-build-with-unbound-1.6.1.patch
@@ -0,0 +1,54 @@
+From bf269dda3c81bb9eaa244b3015d426de38c85ccf Mon Sep 17 00:00:00 2001
+From: =?UTF-8?q?Carles=20Pag=C3=A8s?= <page@ruiec.cat>
+Date: Fri, 3 Mar 2017 09:59:09 +0100
+Subject: [PATCH] Fix build with unbound 1.6.1
+
+From their changelog: Fix to rename ub_callback_t to ub_callback_type, because POSIX reserves _t typedefs
+---
+ postlicyd/dns.c       | 2 +-
+ postlicyd/dns.h       | 2 +-
+ postlicyd/spf-proto.c | 2 +-
+ 3 files changed, 3 insertions(+), 3 deletions(-)
+
+diff --git a/postlicyd/dns.c b/postlicyd/dns.c
+index d8409c2..97f1c4d 100644
+--- a/postlicyd/dns.c
++++ b/postlicyd/dns.c
+@@ -123,7 +123,7 @@ static int dns_handler(client_t *event, void *config)
+ }
+ 
+ bool dns_resolve(const char *hostname, dns_rrtype_t type,
+-                 ub_callback_t callback, void *data)
++                 ub_callback_type callback, void *data)
+ {
+     if (_G.ctx == NULL) {
+         _G.ctx = ub_ctx_create();
+diff --git a/postlicyd/dns.h b/postlicyd/dns.h
+index d84de3b..905b924 100644
+--- a/postlicyd/dns.h
++++ b/postlicyd/dns.h
+@@ -89,7 +89,7 @@ typedef void (*dns_result_callback_f)(dns_result_t *result, void *data);
+  */
+ __attribute__((nonnull(1,3,4)))
+ bool dns_resolve(const char *hostname, dns_rrtype_t type,
+-                 ub_callback_t callback, void *data);
++                 ub_callback_type callback, void *data);
+ 
+ /** Fetch the DNS record of the given type.
+  */
+diff --git a/postlicyd/spf-proto.c b/postlicyd/spf-proto.c
+index 31cb0a5..79a2d83 100644
+--- a/postlicyd/spf-proto.c
++++ b/postlicyd/spf-proto.c
+@@ -279,7 +279,7 @@ static bool spf_validate_domain(const char* restrict domain)
+ }
+ 
+ static bool spf_query(spf_t *spf, const char* query, dns_rrtype_t rtype,
+-                      ub_callback_t cb)
++                      ub_callback_type cb)
+ {
+     buffer_reset(&_G.query_buffer);
+     buffer_addstr(&_G.query_buffer, query);
+-- 
+2.12.0
+
diff --git a/pkgs/by-name/pf/pfixtools/package.nix b/pkgs/by-name/pf/pfixtools/package.nix
new file mode 100644
index 000000000000..1733aadb6ec6
--- /dev/null
+++ b/pkgs/by-name/pf/pfixtools/package.nix
@@ -0,0 +1,84 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  git,
+  gperf,
+  pcre,
+  unbound,
+  libev,
+  tokyocabinet,
+  pkg-config,
+  bash,
+  libsrs2,
+}:
+
+let
+  version = "0.9";
+
+  pfixtoolsSrc = fetchFromGitHub {
+    owner = "Fruneau";
+    repo = "pfixtools";
+    rev = "pfixtools-${version}";
+    sha256 = "1vmbrw686f41n6xfjphfshn96vl07ynvnsyjdw9yfn9bfnldcjcq";
+  };
+
+  srcRoot = pfixtoolsSrc.name;
+
+  libCommonSrc = fetchFromGitHub {
+    owner = "Fruneau";
+    repo = "libcommon";
+    rev = "b07e6bdea3d24748e0d39783d7d817096d10cc67";
+    sha256 = "14fxldp29j4vmfmhfgwwi37pj8cz0flm1aykkxlbgakz92d4pm35";
+  };
+
+in
+
+stdenv.mkDerivation {
+  pname = "pfixtools";
+  inherit version;
+
+  src = pfixtoolsSrc;
+
+  patches = [ ./0001-Fix-build-with-unbound-1.6.1.patch ];
+
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [
+    git
+    gperf
+    pcre
+    unbound
+    libev
+    tokyocabinet
+    bash
+    libsrs2
+  ];
+
+  postUnpack = ''
+    cp -Rp ${libCommonSrc}/* ${srcRoot}/common;
+    chmod -R +w ${srcRoot}/common;
+  '';
+
+  postPatch = ''
+    substituteInPlace postlicyd/policy_tokens.sh \
+                      --replace /bin/bash ${bash}/bin/bash;
+
+    substituteInPlace postlicyd/*_tokens.sh \
+      --replace "unsigned int" "size_t"
+  '';
+
+  env.NIX_CFLAGS_COMPILE = "-Wno-error=unused-result -Wno-error=nonnull-compare -Wno-error=format-truncation";
+
+  makeFlags = [
+    "DESTDIR=$(out)"
+    "prefix="
+  ];
+
+  meta = {
+    description = "Collection of postfix-related tools";
+    license = with lib.licenses; [ bsd3 ];
+    homepage = "https://github.com/Fruneau/pfixtools";
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ jerith666 ];
+  };
+}
diff --git a/pkgs/servers/mail/postfix/0001-Fix-build-with-unbound-1.6.1.patch b/pkgs/servers/mail/postfix/0001-Fix-build-with-unbound-1.6.1.patch
deleted file mode 100644
index 5de22573ea33..000000000000
--- a/pkgs/servers/mail/postfix/0001-Fix-build-with-unbound-1.6.1.patch
+++ /dev/null
@@ -1,54 +0,0 @@
-From bf269dda3c81bb9eaa244b3015d426de38c85ccf Mon Sep 17 00:00:00 2001
-From: =?UTF-8?q?Carles=20Pag=C3=A8s?= <page@ruiec.cat>
-Date: Fri, 3 Mar 2017 09:59:09 +0100
-Subject: [PATCH] Fix build with unbound 1.6.1
-
-From their changelog: Fix to rename ub_callback_t to ub_callback_type, because POSIX reserves _t typedefs
----
- postlicyd/dns.c       | 2 +-
- postlicyd/dns.h       | 2 +-
- postlicyd/spf-proto.c | 2 +-
- 3 files changed, 3 insertions(+), 3 deletions(-)
-
-diff --git a/postlicyd/dns.c b/postlicyd/dns.c
-index d8409c2..97f1c4d 100644
---- a/postlicyd/dns.c
-+++ b/postlicyd/dns.c
-@@ -123,7 +123,7 @@ static int dns_handler(client_t *event, void *config)
- }
- 
- bool dns_resolve(const char *hostname, dns_rrtype_t type,
--                 ub_callback_t callback, void *data)
-+                 ub_callback_type callback, void *data)
- {
-     if (_G.ctx == NULL) {
-         _G.ctx = ub_ctx_create();
-diff --git a/postlicyd/dns.h b/postlicyd/dns.h
-index d84de3b..905b924 100644
---- a/postlicyd/dns.h
-+++ b/postlicyd/dns.h
-@@ -89,7 +89,7 @@ typedef void (*dns_result_callback_f)(dns_result_t *result, void *data);
-  */
- __attribute__((nonnull(1,3,4)))
- bool dns_resolve(const char *hostname, dns_rrtype_t type,
--                 ub_callback_t callback, void *data);
-+                 ub_callback_type callback, void *data);
- 
- /** Fetch the DNS record of the given type.
-  */
-diff --git a/postlicyd/spf-proto.c b/postlicyd/spf-proto.c
-index 31cb0a5..79a2d83 100644
---- a/postlicyd/spf-proto.c
-+++ b/postlicyd/spf-proto.c
-@@ -279,7 +279,7 @@ static bool spf_validate_domain(const char* restrict domain)
- }
- 
- static bool spf_query(spf_t *spf, const char* query, dns_rrtype_t rtype,
--                      ub_callback_t cb)
-+                      ub_callback_type cb)
- {
-     buffer_reset(&_G.query_buffer);
-     buffer_addstr(&_G.query_buffer, query);
--- 
-2.12.0
-
diff --git a/pkgs/servers/mail/postfix/pfixtools.nix b/pkgs/servers/mail/postfix/pfixtools.nix
deleted file mode 100644
index 1733aadb6ec6..000000000000
--- a/pkgs/servers/mail/postfix/pfixtools.nix
+++ /dev/null
@@ -1,84 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitHub,
-  git,
-  gperf,
-  pcre,
-  unbound,
-  libev,
-  tokyocabinet,
-  pkg-config,
-  bash,
-  libsrs2,
-}:
-
-let
-  version = "0.9";
-
-  pfixtoolsSrc = fetchFromGitHub {
-    owner = "Fruneau";
-    repo = "pfixtools";
-    rev = "pfixtools-${version}";
-    sha256 = "1vmbrw686f41n6xfjphfshn96vl07ynvnsyjdw9yfn9bfnldcjcq";
-  };
-
-  srcRoot = pfixtoolsSrc.name;
-
-  libCommonSrc = fetchFromGitHub {
-    owner = "Fruneau";
-    repo = "libcommon";
-    rev = "b07e6bdea3d24748e0d39783d7d817096d10cc67";
-    sha256 = "14fxldp29j4vmfmhfgwwi37pj8cz0flm1aykkxlbgakz92d4pm35";
-  };
-
-in
-
-stdenv.mkDerivation {
-  pname = "pfixtools";
-  inherit version;
-
-  src = pfixtoolsSrc;
-
-  patches = [ ./0001-Fix-build-with-unbound-1.6.1.patch ];
-
-  nativeBuildInputs = [ pkg-config ];
-  buildInputs = [
-    git
-    gperf
-    pcre
-    unbound
-    libev
-    tokyocabinet
-    bash
-    libsrs2
-  ];
-
-  postUnpack = ''
-    cp -Rp ${libCommonSrc}/* ${srcRoot}/common;
-    chmod -R +w ${srcRoot}/common;
-  '';
-
-  postPatch = ''
-    substituteInPlace postlicyd/policy_tokens.sh \
-                      --replace /bin/bash ${bash}/bin/bash;
-
-    substituteInPlace postlicyd/*_tokens.sh \
-      --replace "unsigned int" "size_t"
-  '';
-
-  env.NIX_CFLAGS_COMPILE = "-Wno-error=unused-result -Wno-error=nonnull-compare -Wno-error=format-truncation";
-
-  makeFlags = [
-    "DESTDIR=$(out)"
-    "prefix="
-  ];
-
-  meta = {
-    description = "Collection of postfix-related tools";
-    license = with lib.licenses; [ bsd3 ];
-    homepage = "https://github.com/Fruneau/pfixtools";
-    platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ jerith666 ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 85555409a1cf..0bd2628fd7d1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11448,8 +11448,6 @@ with pkgs;
     tbb = tbb_2021_11;
   };
 
-  pfixtools = callPackage ../servers/mail/postfix/pfixtools.nix { };
-
   pflogsumm = callPackage ../servers/mail/postfix/pflogsumm.nix { };
 
   system-sendmail = lowPrio (callPackage ../servers/mail/system-sendmail { });

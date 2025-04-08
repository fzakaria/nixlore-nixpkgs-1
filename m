From: "Markus Theil" <theil.markus@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] openssl: 3.4.1 -> 3.5.0
Date: Tue, 08 Apr 2025 14:56:16 +0000
Message-ID: <397123.patch.a1de5187fbdb@nixpkgs.nixlore.dev>
In-Reply-To: <397123@nixpkgs.nixlore.dev>
References: <397123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397123/commits/a1de5187fbdb70c5d350dbdd7028cb09ccb2cb56
X-GitHub-Login: thillux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This release introduces PCQ and server side
QUIC support.

Changelog:
https://github.com/openssl/openssl/blob/openssl-3.5/CHANGES.md#openssl-35

Signed-off-by: Markus Theil <theil.markus@gmail.com>
---
 .../3.4/use-etc-ssl-certs-darwin.patch        | 13 --------
 .../openssl/3.4/use-etc-ssl-certs.patch       | 13 --------
 .../libraries/openssl/3.5/quic_accept.patch   | 32 +++++++++++++++++++
 .../3.5/use-etc-ssl-certs-darwin.patch        | 13 ++++++++
 .../openssl/3.5/use-etc-ssl-certs.patch       | 13 ++++++++
 .../development/libraries/openssl/default.nix | 13 +++++---
 pkgs/top-level/all-packages.nix               |  4 +--
 7 files changed, 68 insertions(+), 33 deletions(-)
 delete mode 100644 pkgs/development/libraries/openssl/3.4/use-etc-ssl-certs-darwin.patch
 delete mode 100644 pkgs/development/libraries/openssl/3.4/use-etc-ssl-certs.patch
 create mode 100644 pkgs/development/libraries/openssl/3.5/quic_accept.patch
 create mode 100644 pkgs/development/libraries/openssl/3.5/use-etc-ssl-certs-darwin.patch
 create mode 100644 pkgs/development/libraries/openssl/3.5/use-etc-ssl-certs.patch

diff --git a/pkgs/development/libraries/openssl/3.4/use-etc-ssl-certs-darwin.patch b/pkgs/development/libraries/openssl/3.4/use-etc-ssl-certs-darwin.patch
deleted file mode 100644
index e8b07b4ae599..000000000000
--- a/pkgs/development/libraries/openssl/3.4/use-etc-ssl-certs-darwin.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/include/internal/common.h b/include/internal/common.h
-index 15666f1..d91e25b 100644
---- a/include/internal/common.h
-+++ b/include/internal/common.h
-@@ -83,7 +83,7 @@ __owur static ossl_inline int ossl_assert_int(int expr, const char *exprstr,
- # ifndef OPENSSL_SYS_VMS
- #  define X509_CERT_AREA          OPENSSLDIR
- #  define X509_CERT_DIR           OPENSSLDIR "/certs"
--#  define X509_CERT_FILE          OPENSSLDIR "/cert.pem"
-+#  define X509_CERT_FILE          "/nix/var/nix/profiles/default/etc/ssl/certs/ca-bundle.crt"
- #  define X509_PRIVATE_DIR        OPENSSLDIR "/private"
- #  define CTLOG_FILE              OPENSSLDIR "/ct_log_list.cnf"
- # else
diff --git a/pkgs/development/libraries/openssl/3.4/use-etc-ssl-certs.patch b/pkgs/development/libraries/openssl/3.4/use-etc-ssl-certs.patch
deleted file mode 100644
index 13a36fbcd031..000000000000
--- a/pkgs/development/libraries/openssl/3.4/use-etc-ssl-certs.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/include/internal/common.h b/include/internal/common.h
-index 15666f1..d91e25b 100644
---- a/include/internal/common.h
-+++ b/include/internal/common.h
-@@ -83,7 +83,7 @@ __owur static ossl_inline int ossl_assert_int(int expr, const char *exprstr,
- # ifndef OPENSSL_SYS_VMS
- #  define X509_CERT_AREA          OPENSSLDIR
- #  define X509_CERT_DIR           OPENSSLDIR "/certs"
--#  define X509_CERT_FILE          OPENSSLDIR "/cert.pem"
-+#  define X509_CERT_FILE          "/etc/ssl/certs/ca-certificates.crt"
- #  define X509_PRIVATE_DIR        OPENSSLDIR "/private"
- #  define CTLOG_FILE              OPENSSLDIR "/ct_log_list.cnf"
- # else
diff --git a/pkgs/development/libraries/openssl/3.5/quic_accept.patch b/pkgs/development/libraries/openssl/3.5/quic_accept.patch
new file mode 100644
index 000000000000..502380ab61d6
--- /dev/null
+++ b/pkgs/development/libraries/openssl/3.5/quic_accept.patch
@@ -0,0 +1,32 @@
+From 38bf6f3036d1baddbe4618a219aaf17d460091d9 Mon Sep 17 00:00:00 2001
+From: Matt Caswell <matt@openssl.org>
+Date: Mon, 7 Apr 2025 09:58:30 +0100
+Subject: [PATCH] Fix SSL_accept()
+MIME-Version: 1.0
+Content-Type: text/plain; charset=UTF-8
+Content-Transfer-Encoding: 8bit
+
+If you have a QUIC server SSL connection object, you should be able to
+call SSL_accept() on it.
+
+Fixes #27282
+
+Reviewed-by: Neil Horman <nhorman@openssl.org>
+Reviewed-by: Saša Nedvědický <sashan@openssl.org>
+(Merged from https://github.com/openssl/openssl/pull/27283)
+---
+ ssl/quic/quic_method.c | 4 ++--
+ 1 file changed, 2 insertions(+), 2 deletions(-)
+
+diff --git a/ssl/quic/quic_method.c b/ssl/quic/quic_method.c
+index 0de2bca47e6bb..8092855efc61a 100644
+--- a/ssl/quic/quic_method.c
++++ b/ssl/quic/quic_method.c
+@@ -23,5 +23,5 @@ IMPLEMENT_quic_meth_func(OSSL_QUIC_ANY_VERSION,
+ 
+ IMPLEMENT_quic_meth_func(OSSL_QUIC_ANY_VERSION,
+                          OSSL_QUIC_server_method,
+-                         ssl_undefined_function,
+-                         ossl_quic_connect, ssl3_undef_enc_method)
++                         ossl_quic_accept,
++                         ssl_undefined_function, ssl3_undef_enc_method)
diff --git a/pkgs/development/libraries/openssl/3.5/use-etc-ssl-certs-darwin.patch b/pkgs/development/libraries/openssl/3.5/use-etc-ssl-certs-darwin.patch
new file mode 100644
index 000000000000..e8b07b4ae599
--- /dev/null
+++ b/pkgs/development/libraries/openssl/3.5/use-etc-ssl-certs-darwin.patch
@@ -0,0 +1,13 @@
+diff --git a/include/internal/common.h b/include/internal/common.h
+index 15666f1..d91e25b 100644
+--- a/include/internal/common.h
++++ b/include/internal/common.h
+@@ -83,7 +83,7 @@ __owur static ossl_inline int ossl_assert_int(int expr, const char *exprstr,
+ # ifndef OPENSSL_SYS_VMS
+ #  define X509_CERT_AREA          OPENSSLDIR
+ #  define X509_CERT_DIR           OPENSSLDIR "/certs"
+-#  define X509_CERT_FILE          OPENSSLDIR "/cert.pem"
++#  define X509_CERT_FILE          "/nix/var/nix/profiles/default/etc/ssl/certs/ca-bundle.crt"
+ #  define X509_PRIVATE_DIR        OPENSSLDIR "/private"
+ #  define CTLOG_FILE              OPENSSLDIR "/ct_log_list.cnf"
+ # else
diff --git a/pkgs/development/libraries/openssl/3.5/use-etc-ssl-certs.patch b/pkgs/development/libraries/openssl/3.5/use-etc-ssl-certs.patch
new file mode 100644
index 000000000000..13a36fbcd031
--- /dev/null
+++ b/pkgs/development/libraries/openssl/3.5/use-etc-ssl-certs.patch
@@ -0,0 +1,13 @@
+diff --git a/include/internal/common.h b/include/internal/common.h
+index 15666f1..d91e25b 100644
+--- a/include/internal/common.h
++++ b/include/internal/common.h
+@@ -83,7 +83,7 @@ __owur static ossl_inline int ossl_assert_int(int expr, const char *exprstr,
+ # ifndef OPENSSL_SYS_VMS
+ #  define X509_CERT_AREA          OPENSSLDIR
+ #  define X509_CERT_DIR           OPENSSLDIR "/certs"
+-#  define X509_CERT_FILE          OPENSSLDIR "/cert.pem"
++#  define X509_CERT_FILE          "/etc/ssl/certs/ca-certificates.crt"
+ #  define X509_PRIVATE_DIR        OPENSSLDIR "/private"
+ #  define CTLOG_FILE              OPENSSLDIR "/ct_log_list.cnf"
+ # else
diff --git a/pkgs/development/libraries/openssl/default.nix b/pkgs/development/libraries/openssl/default.nix
index 50d2c25e56f2..5d68a79a03b4 100644
--- a/pkgs/development/libraries/openssl/default.nix
+++ b/pkgs/development/libraries/openssl/default.nix
@@ -370,9 +370,9 @@ in
     };
   };
 
-  openssl_3_4 = common {
-    version = "3.4.1";
-    hash = "sha256-ACotazC1i/S+pGxDvdljZar42qbEKHgqpP7uBtoZffM=";
+  openssl_3_5 = common {
+    version = "3.5.0";
+    hash = "sha256-NE0KefGpsIApsHROLMQBpD+ckKzRBE0JpTC0iFqOn8A=";
 
     patches = [
       ./3.0/nix-ssl-cert-file.patch
@@ -383,10 +383,13 @@ in
 
       (
         if stdenv.hostPlatform.isDarwin then
-          ./3.4/use-etc-ssl-certs-darwin.patch
+          ./3.5/use-etc-ssl-certs-darwin.patch
         else
-          ./3.4/use-etc-ssl-certs.patch
+          ./3.5/use-etc-ssl-certs.patch
       )
+
+      # can be dropped again with 3.5.1, see: https://github.com/openssl/openssl/issues/27282
+      ./3.5/quic_accept.patch
     ];
 
     withDocs = true;
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a7f8ab0af6dc..acc339ad397d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9250,7 +9250,7 @@ with pkgs;
 
   libressl = libressl_4_0;
 
-  openssl = openssl_3_4;
+  openssl = openssl_3_5;
 
   openssl_legacy = openssl.override {
     conf = ../development/libraries/openssl/3.0/legacy.cnf;
@@ -9259,7 +9259,7 @@ with pkgs;
   inherit (callPackages ../development/libraries/openssl { })
     openssl_1_1
     openssl_3
-    openssl_3_4
+    openssl_3_5
     ;
 
   openwebrx = callPackage ../applications/radio/openwebrx {

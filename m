From: "Piotr Kwiecinski" <2151333+piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] php81: replace local patch with an official commit
Date: Sat, 24 Aug 2024 12:21:39 +0000
Message-ID: <337001.patch.8f66f0bcf94e@nixpkgs.nixlore.dev>
In-Reply-To: <337001@nixpkgs.nixlore.dev>
References: <337001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337001/commits/8f66f0bcf94e11f6c67459dbe8f3ff4aa9abbbae
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/php/8.1.nix     |  5 +++-
 ...php81-fix-libxml2-2.13-compatibility.patch | 28 -------------------
 pkgs/top-level/php-packages.nix               | 25 +++++++++++++----
 3 files changed, 24 insertions(+), 34 deletions(-)
 delete mode 100644 pkgs/development/interpreters/php/php81-fix-libxml2-2.13-compatibility.patch

diff --git a/pkgs/development/interpreters/php/8.1.nix b/pkgs/development/interpreters/php/8.1.nix
index 204bf316e842..8e606f5ccb40 100644
--- a/pkgs/development/interpreters/php/8.1.nix
+++ b/pkgs/development/interpreters/php/8.1.nix
@@ -21,7 +21,10 @@ let
       })
       # Backport of PHP_LIBXML_IGNORE_DEPRECATIONS_START and PHP_LIBXML_IGNORE_DEPRECATIONS_END
       # Required for libxml2 2.13 compatibility patch.
-      ./php81-fix-libxml2-2.13-compatibility.patch
+      (fetchpatch {
+        url = "https://github.com/php/php-src/commit/e2d97314ab342d434e778cd00a2f34e4bdb07664.patch";
+        hash = "sha256-w0hyYUgbRGpvIBfWeDTSEUGpiJdyrtNjKy+Fn1vyAO0=";
+      })
       # Fix build with libxml2 2.13+. Has to be applied after libxml2 2.12 patch.
       (fetchpatch {
         url = "https://github.com/php/php-src/commit/9b4f6b09d58a4e54ee60443bf9a8b166852c03e0.patch";
diff --git a/pkgs/development/interpreters/php/php81-fix-libxml2-2.13-compatibility.patch b/pkgs/development/interpreters/php/php81-fix-libxml2-2.13-compatibility.patch
deleted file mode 100644
index b4624676ee29..000000000000
--- a/pkgs/development/interpreters/php/php81-fix-libxml2-2.13-compatibility.patch
+++ /dev/null
@@ -1,28 +0,0 @@
-diff --git a/ext/libxml/php_libxml.h b/ext/libxml/php_libxml.h
-index a1011f0b17..7a7622c482 100644
---- a/ext/libxml/php_libxml.h
-+++ b/ext/libxml/php_libxml.h
-@@ -119,6 +119,23 @@ PHP_LIBXML_API void php_libxml_shutdown(void);
- ZEND_TSRMLS_CACHE_EXTERN()
- #endif
- 
-+#if defined(__clang__)
-+# define PHP_LIBXML_IGNORE_DEPRECATIONS_START \
-+	_Pragma("clang diagnostic push") \
-+	_Pragma("clang diagnostic ignored \"-Wdeprecated-declarations\"")
-+# define PHP_LIBXML_IGNORE_DEPRECATIONS_END \
-+	_Pragma("clang diagnostic pop")
-+#elif defined(__GNUC__)
-+# define PHP_LIBXML_IGNORE_DEPRECATIONS_START \
-+	_Pragma("GCC diagnostic push") \
-+	_Pragma("GCC diagnostic ignored \"-Wdeprecated-declarations\"")
-+# define PHP_LIBXML_IGNORE_DEPRECATIONS_END \
-+	_Pragma("GCC diagnostic pop")
-+#else
-+# define PHP_LIBXML_IGNORE_DEPRECATIONS_START
-+# define PHP_LIBXML_IGNORE_DEPRECATIONS_END
-+#endif
-+
- /* Other extension may override the global state options, these global options
-  * are copied initially to ctxt->options. Set the options to a known good value.
-  * See libxml2 globals.c and parserInternals.c.
diff --git a/pkgs/top-level/php-packages.nix b/pkgs/top-level/php-packages.nix
index e85ae6dea40a..e8b4abf0e907 100644
--- a/pkgs/top-level/php-packages.nix
+++ b/pkgs/top-level/php-packages.nix
@@ -404,7 +404,10 @@ in {
             })
           ] ++ lib.optionals (lib.versions.majorMinor php.version == "8.1") [
             # Backport of PHP_LIBXML_IGNORE_DEPRECATIONS_START and PHP_LIBXML_IGNORE_DEPRECATIONS_END
-            ../development/interpreters/php/php81-fix-libxml2-2.13-compatibility.patch
+            (fetchpatch {
+              url = "https://github.com/php/php-src/commit/e2d97314ab342d434e778cd00a2f34e4bdb07664.patch";
+              hash = "sha256-w0hyYUgbRGpvIBfWeDTSEUGpiJdyrtNjKy+Fn1vyAO0=";
+            })
             # Fix build with libxml2 2.13+. Has to be applied after libxml2 2.12 patch.
             (fetchpatch {
               url = "https://github.com/php/php-src/commit/9b4f6b09d58a4e54ee60443bf9a8b166852c03e0.patch";
@@ -646,7 +649,10 @@ in {
             })
             # Backport of PHP_LIBXML_IGNORE_DEPRECATIONS_START and PHP_LIBXML_IGNORE_DEPRECATIONS_END
             # Required for libxml2 2.13 compatibility patch.
-            ../development/interpreters/php/php81-fix-libxml2-2.13-compatibility.patch
+            (fetchpatch {
+              url = "https://github.com/php/php-src/commit/e2d97314ab342d434e778cd00a2f34e4bdb07664.patch";
+              hash = "sha256-w0hyYUgbRGpvIBfWeDTSEUGpiJdyrtNjKy+Fn1vyAO0=";
+            })
             # Fix build with libxml2 2.13+. Has to be applied after libxml2 2.12 patch.
             (fetchpatch {
               url = "https://github.com/php/php-src/commit/9b4f6b09d58a4e54ee60443bf9a8b166852c03e0.patch";
@@ -693,7 +699,10 @@ in {
             })
             # Backport of PHP_LIBXML_IGNORE_DEPRECATIONS_START and PHP_LIBXML_IGNORE_DEPRECATIONS_END
             # Required for libxml2 2.13 compatibility patch.
-            ../development/interpreters/php/php81-fix-libxml2-2.13-compatibility.patch
+            (fetchpatch {
+              url = "https://github.com/php/php-src/commit/e2d97314ab342d434e778cd00a2f34e4bdb07664.patch";
+              hash = "sha256-w0hyYUgbRGpvIBfWeDTSEUGpiJdyrtNjKy+Fn1vyAO0=";
+            })
             # Fix build with libxml2 2.13+. Has to be applied after libxml2 2.12 patch.
             (fetchpatch {
               url = "https://github.com/php/php-src/commit/9b4f6b09d58a4e54ee60443bf9a8b166852c03e0.patch";
@@ -755,7 +764,10 @@ in {
             })
             # Backport of PHP_LIBXML_IGNORE_DEPRECATIONS_START and PHP_LIBXML_IGNORE_DEPRECATIONS_END
             # Required for libxml2 2.13 compatibility patch.
-            ../development/interpreters/php/php81-fix-libxml2-2.13-compatibility.patch
+            (fetchpatch {
+              url = "https://github.com/php/php-src/commit/e2d97314ab342d434e778cd00a2f34e4bdb07664.patch";
+              hash = "sha256-w0hyYUgbRGpvIBfWeDTSEUGpiJdyrtNjKy+Fn1vyAO0=";
+            })
             # Fix build with libxml2 2.13+. Has to be applied after libxml2 2.12 patch.
             (fetchpatch {
               url = "https://github.com/php/php-src/commit/9b4f6b09d58a4e54ee60443bf9a8b166852c03e0.patch";
@@ -802,7 +814,10 @@ in {
             })
             # Backport of PHP_LIBXML_IGNORE_DEPRECATIONS_START and PHP_LIBXML_IGNORE_DEPRECATIONS_END
             # Required for libxml2 2.13 compatibility patch.
-            ../development/interpreters/php/php81-fix-libxml2-2.13-compatibility.patch
+            (fetchpatch {
+              url = "https://github.com/php/php-src/commit/e2d97314ab342d434e778cd00a2f34e4bdb07664.patch";
+              hash = "sha256-w0hyYUgbRGpvIBfWeDTSEUGpiJdyrtNjKy+Fn1vyAO0=";
+            })
             # Fix build with libxml2 2.13+. Has to be applied after libxml2 2.12 patch.
             (fetchpatch {
               url = "https://github.com/php/php-src/commit/9b4f6b09d58a4e54ee60443bf9a8b166852c03e0.patch";

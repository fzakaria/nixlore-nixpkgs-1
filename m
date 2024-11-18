From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] librist: 0.2.10 -> 0.2.11
Date: Mon, 18 Nov 2024 22:00:04 +0000
Message-ID: <357091.patch.1149c17b1826@nixpkgs.nixlore.dev>
In-Reply-To: <357091@nixpkgs.nixlore.dev>
References: <357091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357091/commits/1149c17b18266b7f3ec02de9b3ae85a1f369dcd9
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: https://code.videolan.org/rist/librist/-/tags/v0.2.11
---
 pkgs/by-name/li/librist/darwin.patch | 16 ----------------
 pkgs/by-name/li/librist/musl.patch   | 16 ----------------
 pkgs/by-name/li/librist/package.nix  | 11 ++---------
 3 files changed, 2 insertions(+), 41 deletions(-)
 delete mode 100644 pkgs/by-name/li/librist/darwin.patch
 delete mode 100644 pkgs/by-name/li/librist/musl.patch

diff --git a/pkgs/by-name/li/librist/darwin.patch b/pkgs/by-name/li/librist/darwin.patch
deleted file mode 100644
index 6a5cc8459a36..000000000000
--- a/pkgs/by-name/li/librist/darwin.patch
+++ /dev/null
@@ -1,16 +0,0 @@
-diff --git a/tools/srp_shared.c b/tools/srp_shared.c
-index f782126..23e82a5 100644
---- a/tools/srp_shared.c
-+++ b/tools/srp_shared.c
-@@ -173,7 +173,11 @@ void user_verifier_lookup(char * username,
- 	if (stat(srpfile, &buf) != 0)
- 		return;
- 
-+#if defined(__APPLE__)
-+	*generation = ((uint64_t)buf.st_mtimespec.tv_sec << 32) | buf.st_mtimespec.tv_nsec;
-+#else
- 	*generation = ((uint64_t)buf.st_mtim.tv_sec << 32) | buf.st_mtim.tv_nsec;
-+#endif
- #endif
- 
- 	if (!lookup_data || !hashversion)
diff --git a/pkgs/by-name/li/librist/musl.patch b/pkgs/by-name/li/librist/musl.patch
deleted file mode 100644
index 95f432549777..000000000000
--- a/pkgs/by-name/li/librist/musl.patch
+++ /dev/null
@@ -1,16 +0,0 @@
-diff --git a/test/rist/unit/srp_examples.c b/test/rist/unit/srp_examples.c
-index 1c5193d..6f835b5 100644
---- a/test/rist/unit/srp_examples.c
-+++ b/test/rist/unit/srp_examples.c
-@@ -16,6 +16,11 @@
- #define DEBUG_USE_EXAMPLE_CONSTANTS 1
- 
- #if HAVE_MBEDTLS
-+// musl's sched.h includes a prototype for calloc, so we need to make
-+// sure it's already been included before we redefine it to something
-+// that won't expand to a valid prototype.
-+#include <sched.h>
-+
- #define malloc(size) _test_malloc(size, __FILE__, __LINE__)
- #define calloc(num, size) _test_calloc(num, size, __FILE__, __LINE__)
- #define free(obj) _test_free(obj, __FILE__, __LINE__)
diff --git a/pkgs/by-name/li/librist/package.nix b/pkgs/by-name/li/librist/package.nix
index 97fbece7aa27..b030508541ec 100644
--- a/pkgs/by-name/li/librist/package.nix
+++ b/pkgs/by-name/li/librist/package.nix
@@ -11,23 +11,16 @@
 
 stdenv.mkDerivation rec {
   pname = "librist";
-  version = "0.2.10";
+  version = "0.2.11";
 
   src = fetchFromGitLab {
     domain = "code.videolan.org";
     owner = "rist";
     repo = "librist";
     rev = "v${version}";
-    hash = "sha256-8N4wQXxjNZuNGx/c7WVAV5QS48Bff5G3t11UkihT+K0=";
+    hash = "sha256-xWqyQl3peB/ENReMcDHzIdKXXCYOJYbhhG8tcSh36dY=";
   };
 
-  patches = [
-    # https://github.com/NixOS/nixpkgs/pull/257020
-    ./darwin.patch
-    # https://code.videolan.org/rist/librist/-/merge_requests/257
-    ./musl.patch
-  ];
-
   nativeBuildInputs = [
     meson
     ninja

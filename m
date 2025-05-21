From: "alyaeanyx" <alyaeanyx@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 040/100] odyssey: fix build
Date: Wed, 21 May 2025 16:47:38 +0000
Message-ID: <409481.patch.a0dbe9449e25@nixpkgs.nixlore.dev>
In-Reply-To: <409481@nixpkgs.nixlore.dev>
References: <409481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409481/commits/a0dbe9449e2529072a041d55f1e27b487fcbe692
X-GitHub-Login: TheTaoOfSu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a4bb668ee9a5577ce55f3360f377e277795a7470)
---
 pkgs/by-name/od/odyssey/fix-missing-c-header.patch | 12 ++++++++++++
 pkgs/by-name/od/odyssey/package.nix                |  5 +++++
 2 files changed, 17 insertions(+)
 create mode 100644 pkgs/by-name/od/odyssey/fix-missing-c-header.patch

diff --git a/pkgs/by-name/od/odyssey/fix-missing-c-header.patch b/pkgs/by-name/od/odyssey/fix-missing-c-header.patch
new file mode 100644
index 000000000000..f3312e5e2495
--- /dev/null
+++ b/pkgs/by-name/od/odyssey/fix-missing-c-header.patch
@@ -0,0 +1,12 @@
+diff --git a/third_party/kiwi/kiwi.h b/third_party/kiwi/kiwi.h
+index d3bf4113..a8a2ad6e 100644
+--- a/third_party/kiwi/kiwi.h
++++ b/third_party/kiwi/kiwi.h
+@@ -15,6 +15,7 @@
+ #include <string.h>
+ #include <pthread.h>
+ #include <assert.h>
++#include <ctype.h>
+ #include <machinarium.h>
+ 
+ #include "kiwi/macro.h"
diff --git a/pkgs/by-name/od/odyssey/package.nix b/pkgs/by-name/od/odyssey/package.nix
index 39766cf81224..b6d4217b450a 100644
--- a/pkgs/by-name/od/odyssey/package.nix
+++ b/pkgs/by-name/od/odyssey/package.nix
@@ -26,6 +26,8 @@ stdenv.mkDerivation rec {
       url = "https://github.com/yandex/odyssey/commit/01ca5b345c4483add7425785c9c33dfa2c135d63.patch";
       sha256 = "sha256-8UPkZkiI08ZZL6GShhug/5/kOVrmdqYlsD1bcqfxg/w=";
     })
+    # Fixes kiwi build.
+    ./fix-missing-c-header.patch
   ];
 
   nativeBuildInputs = [ cmake ];
@@ -34,6 +36,9 @@ stdenv.mkDerivation rec {
     libpq
     zstd
   ];
+
+  env.NIX_CFLAGS_COMPILE = "-Wno-error=implicit-int -Wno-error=incompatible-pointer-types";
+
   cmakeFlags = [
     "-DBUILD_COMPRESSION=ON"
     "-DPOSTGRESQL_INCLUDE_DIR=${lib.getDev libpq}/include/postgresql/server"

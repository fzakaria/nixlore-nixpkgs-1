From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] jemalloc: use page size
Date: Thu, 20 Feb 2025 21:05:11 +0000
Message-ID: <383756.patch.4db17b57dcaf@nixpkgs.nixlore.dev>
In-Reply-To: <383756@nixpkgs.nixlore.dev>
References: <383756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383756/commits/4db17b57dcaf368bf1606f6fabb5308690e8547b
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/jemalloc/default.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/jemalloc/default.nix b/pkgs/development/libraries/jemalloc/default.nix
index 9c2eeadd676e..fe18fed3ab27 100644
--- a/pkgs/development/libraries/jemalloc/default.nix
+++ b/pkgs/development/libraries/jemalloc/default.nix
@@ -48,7 +48,16 @@ stdenv.mkDerivation rec {
     ]
     # AArch64 has configurable page size up to 64k. The default configuration
     # for jemalloc only supports 4k page sizes.
-    ++ lib.optional stdenv.hostPlatform.isAarch64 "--with-lg-page=16"
+    ++ lib.optional stdenv.hostPlatform.isAarch64 "--with-lg-page=${
+      {
+        "4" = "12";
+        "8" = "13";
+        "16" = "14";
+        "32" = "15";
+        "64" = "16";
+      }
+      ."${builtins.toString (stdenv.hostPlatform.pageSize.min / 1024)}"
+    }"
     # See https://github.com/jemalloc/jemalloc/issues/1997
     # Using a value of 48 should work on both emulated and native x86_64-darwin.
     ++ lib.optional (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64) "--with-lg-vaddr=48";

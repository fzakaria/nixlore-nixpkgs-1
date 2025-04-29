From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jemalloc: fix loongarch64-linux build
Date: Tue, 29 Apr 2025 09:23:14 +0000
Message-ID: <402779.patch.5fe151516aac@nixpkgs.nixlore.dev>
In-Reply-To: <402779@nixpkgs.nixlore.dev>
References: <402779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402779/commits/5fe151516aac45ffb13bea446d713f9de5491c17
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/jemalloc/default.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/jemalloc/default.nix b/pkgs/development/libraries/jemalloc/default.nix
index 05a82ccffb13..b6ad34e05f40 100644
--- a/pkgs/development/libraries/jemalloc/default.nix
+++ b/pkgs/development/libraries/jemalloc/default.nix
@@ -74,7 +74,14 @@ stdenv.mkDerivation rec {
     # The upstream default is dependent on the builders' page size
     # https://github.com/jemalloc/jemalloc/issues/467
     # https://sources.debian.org/src/jemalloc/5.3.0-3/debian/rules/
-    ++ [ (if stdenv.hostPlatform.isAarch64 then "--with-lg-page=16" else "--with-lg-page=12") ]
+    ++ [
+      (
+        if (stdenv.hostPlatform.isAarch64 || stdenv.hostPlatform.isLoongArch64) then
+          "--with-lg-page=16"
+        else
+          "--with-lg-page=12"
+      )
+    ]
     # See https://github.com/jemalloc/jemalloc/issues/1997
     # Using a value of 48 should work on both emulated and native x86_64-darwin.
     ++ lib.optional (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64) "--with-lg-vaddr=48";

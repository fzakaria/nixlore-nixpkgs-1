From: =?utf-8?q?Joshua_Kobsch=C3=A4tzki?= <kobschaetzki@zib.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] squid: make ipv6 configurable
Date: Sat, 25 Jan 2025 17:25:51 +0000
Message-ID: <376754.patch.3be72f3bc292@nixpkgs.nixlore.dev>
In-Reply-To: <376754@nixpkgs.nixlore.dev>
References: <376754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376754/commits/3be72f3bc292ed52b36805ea7eb47b3ec098d80d
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sq/squid/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/sq/squid/package.nix b/pkgs/by-name/sq/squid/package.nix
index d38921626061..73322d9a5797 100644
--- a/pkgs/by-name/sq/squid/package.nix
+++ b/pkgs/by-name/sq/squid/package.nix
@@ -15,6 +15,7 @@
   systemd,
   cppunit,
   esi ? false,
+  ipv6 ? true,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -47,7 +48,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   configureFlags =
     [
-      "--enable-ipv6"
       "--disable-strict-error-checking"
       "--disable-arch-native"
       "--with-openssl"
@@ -58,6 +58,7 @@ stdenv.mkDerivation (finalAttrs: {
       "--enable-x-accelerator-vary"
       "--enable-htcp"
     ]
+    ++ (if ipv6 then [ "--enable-ipv6" ] else [ "--disable-ipv6" ])
     ++ lib.optional (!esi) "--disable-esi"
     ++ lib.optional (
       stdenv.hostPlatform.isLinux && !stdenv.hostPlatform.isMusl

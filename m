From: "Seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] curl: add hyper support
Date: Wed, 20 Nov 2024 12:40:38 +0000
Message-ID: <357552.patch.8bee89004ccd@nixpkgs.nixlore.dev>
In-Reply-To: <357552@nixpkgs.nixlore.dev>
References: <357552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357552/commits/8bee89004ccd265c38147270690052dd48a6639c
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cu/curlMinimal/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/cu/curlMinimal/package.nix b/pkgs/by-name/cu/curlMinimal/package.nix
index 3e2c4fc8ed83..c869be94ed73 100644
--- a/pkgs/by-name/cu/curlMinimal/package.nix
+++ b/pkgs/by-name/cu/curlMinimal/package.nix
@@ -24,6 +24,7 @@
 , scpSupport ? zlibSupport && !stdenv.hostPlatform.isSunOS && !stdenv.hostPlatform.isCygwin, libssh2
 , wolfsslSupport ? false, wolfssl
 , rustlsSupport ? false, rustls-ffi
+, hyperSupport ? false, libhyper
 , zlibSupport ? true, zlib
 , zstdSupport ? false, zstd
 
@@ -108,6 +109,7 @@ stdenv.mkDerivation (finalAttrs: {
     lib.optional scpSupport libssh2 ++
     lib.optional wolfsslSupport wolfssl ++
     lib.optional rustlsSupport rustls-ffi ++
+    lib.optional hyperSupport libhyper ++
     lib.optional zlibSupport zlib ++
     lib.optional zstdSupport zstd ++
     lib.optionals stdenv.hostPlatform.isDarwin (with darwin.apple_sdk.frameworks; [
@@ -140,6 +142,7 @@ stdenv.mkDerivation (finalAttrs: {
       (lib.withFeature http3Support "nghttp3")
       (lib.withFeature http3Support "ngtcp2")
       (lib.withFeature rtmpSupport "librtmp")
+      (lib.withFeatureAs hyperSupport "hyper" (toString libhyper))
       (lib.withFeature rustlsSupport "rustls")
       (lib.withFeature zstdSupport "zstd")
       (lib.withFeature pslSupport "libpsl")

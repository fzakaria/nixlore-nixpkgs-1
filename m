From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Using `curl` to retrieve a HTTPS url that requires a self-signed certificate fails on macOS
Date: Fri, 10 Jan 2025 01:04:19 +0000
Message-ID: <337982.c2581534505@nixpkgs.nixlore.dev>
In-Reply-To: <337982@nixpkgs.nixlore.dev>
References: <337982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/337982#issuecomment-2581534505
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
diff --git a/pkgs/by-name/cu/curlMinimal/package.nix b/pkgs/by-name/cu/curlMinimal/package.nix
index 22aa1e4d64f3..6e3e22229620 100644
--- a/pkgs/by-name/cu/curlMinimal/package.nix
+++ b/pkgs/by-name/cu/curlMinimal/package.nix
@@ -24,6 +24,7 @@
 , scpSupport ? zlibSupport && !stdenv.hostPlatform.isSunOS && !stdenv.hostPlatform.isCygwin, libssh2
 , wolfsslSupport ? false, wolfssl
 , rustlsSupport ? false, rustls-ffi
+, secureTransportSupport ? false
 , zlibSupport ? true, zlib
 , zstdSupport ? false, zstd
 
@@ -46,6 +47,7 @@
 # files.
 
 assert !((lib.count (x: x) [ gnutlsSupport opensslSupport wolfsslSupport rustlsSupport ]) > 1);
+assert secureTransportSupport -> stdenv.hostPlatform.isDarwin;
 
 let
   openssl' = if http3Support then quictls else openssl;
@@ -149,6 +151,7 @@ stdenv.mkDerivation (finalAttrs: {
       (lib.withFeature http3Support "ngtcp2")
       (lib.withFeature rtmpSupport "librtmp")
       (lib.withFeature rustlsSupport "rustls")
+      (lib.withFeature secureTransportSupport "secure-transport")
       (lib.withFeature zstdSupport "zstd")
       (lib.withFeature pslSupport "libpsl")
       (lib.withFeatureAs brotliSupport "brotli" (lib.getDev brotli))
@@ -167,7 +170,7 @@ stdenv.mkDerivation (finalAttrs: {
       # Without this curl might detect /etc/ssl/cert.pem at build time on macOS, causing curl to ignore NIX_SSL_CERT_FILE.
       "--without-ca-bundle"
       "--without-ca-path"
-    ] ++ lib.optionals (!gnutlsSupport && !opensslSupport && !wolfsslSupport && !rustlsSupport) [
+    ] ++ lib.optionals (!gnutlsSupport && !opensslSupport && !wolfsslSupport && !rustlsSupport && !secureTransportSupport) [
       "--without-ssl"
     ] ++ lib.optionals (rustlsSupport && !stdenv.hostPlatform.isDarwin) [
       "--with-ca-bundle=/etc/ssl/certs/ca-certificates.crt"
```

Some very lazy patching causes `CURL_SSL_BACKEND=secure-transport` to use the system keychain for certs, which is cute. Well, except for the part where it doesn't support TLS 1.3, according to the configure script's output. Incredible.

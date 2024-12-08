From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unbound: 1.21.1 -> 1.22.0
Date: Sun, 08 Dec 2024 16:39:11 +0000
Message-ID: <350185.c2526211903@nixpkgs.nixlore.dev>
In-Reply-To: <350185@nixpkgs.nixlore.dev>
References: <350185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350185#issuecomment-2526211903
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not able to get it working.

It fails with this error during configurePhase:
```
checking for SSL_is_quic... no
configure: error: No QUIC support detected in OpenSSL. Need OpenSSL version with QUIC support to enable DNS over QUIC with libngtcp2.
```
The offending line is here: https://github.com/NLnetLabs/unbound/blob/release-1.22.0/configure.ac#L1618

Doing a naive `rg SSL_is_quic` in `quictls.dev` reveals that the function does exist. The [Unbound manual](https://unbound.docs.nlnetlabs.nl/en/latest/topics/privacy/dns-over-quic.html) doesn't describe any additional steps either.

---

Patch
```patch
From 17a805da342ae204f811458208953b6ba6768c78 Mon Sep 17 00:00:00 2001
From: Sefa Eyeoglu <contact@scrumplex.net>
Date: Sun, 8 Dec 2024 15:42:53 +0100
Subject: [PATCH] unbound: add DoQ support

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 pkgs/by-name/un/unbound/package.nix | 21 ++++++++++++++++++---
 1 file changed, 18 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/un/unbound/package.nix b/pkgs/by-name/un/unbound/package.nix
index 8b52ebd9dfc2..5f451bcff2f8 100644
--- a/pkgs/by-name/un/unbound/package.nix
+++ b/pkgs/by-name/un/unbound/package.nix
@@ -30,6 +30,9 @@
 , systemd ? null
   # optionally support DNS-over-HTTPS as a server
 , withDoH ? false
+  # optionally support DNS-over-QUIC as a server
+  # NOTE: this replaces openssl with quictls
+, withDoQ ? true
 , withECS ? false
 , withDNSCrypt ? false
 , withDNSTAP ? false
@@ -44,11 +47,20 @@
 , withLto ? !stdenv.hostPlatform.isStatic && !stdenv.hostPlatform.isMinGW
 , withMakeWrapper ? !stdenv.hostPlatform.isMinGW
 , libnghttp2
+, ngtcp2
+, quictls
 
 # for passthru.tests
 , gnutls
 }:
 
+let
+  openssl' =
+    if withDoQ
+    then quictls
+    else openssl;
+in
+
 stdenv.mkDerivation (finalAttrs: {
   pname = "unbound";
   version = "1.22.0";
@@ -68,15 +80,16 @@ stdenv.mkDerivation (finalAttrs: {
     ++ [ pkg-config flex ]
     ++ lib.optionals withPythonModule [ swig ];
 
-  buildInputs = [ openssl nettle expat libevent ]
+  buildInputs = [ openssl' nettle expat libevent ]
     ++ lib.optionals withSystemd [ systemd ]
     ++ lib.optionals withDoH [ libnghttp2 ]
+    ++ lib.optionals withDoQ [ ngtcp2 ]
     ++ lib.optionals withPythonModule [ python ];
 
   enableParallelBuilding = true;
 
   configureFlags = [
-    "--with-ssl=${openssl.dev}"
+    "--with-ssl=${openssl'.dev}"
     "--with-libexpat=${expat.dev}"
     "--with-libevent=${libevent.dev}"
     "--localstatedir=/var"
@@ -93,6 +106,8 @@ stdenv.mkDerivation (finalAttrs: {
     "--with-pythonmodule"
   ] ++ lib.optionals withDoH [
     "--with-libnghttp2=${libnghttp2.dev}"
+  ] ++ lib.optionals withDoQ [
+    "--with-libngtcp2=${ngtcp2.dev}"
   ] ++ lib.optionals withECS [
     "--enable-subnet"
   ] ++ lib.optionals withDNSCrypt [
@@ -132,7 +147,7 @@ stdenv.mkDerivation (finalAttrs: {
     make unbound-event-install
   '' + lib.optionalString withMakeWrapper ''
     wrapProgram $out/bin/unbound-control-setup \
-      --prefix PATH : ${lib.makeBinPath [ openssl ]}
+      --prefix PATH : ${lib.makeBinPath [ openssl' ]}
   '' + lib.optionalString (withMakeWrapper && withPythonModule) ''
     wrapProgram $out/bin/unbound \
       --prefix PYTHONPATH : "$out/${python.sitePackages}" \
-- 
2.47.0
```

From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] curl: display proper error message when encountering not trusted certificate
Date: Mon, 28 Oct 2024 15:40:35 +0000
Message-ID: <351920.patch.ffbd9a705c43@nixpkgs.nixlore.dev>
In-Reply-To: <351920@nixpkgs.nixlore.dev>
References: <351920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351920/commits/ffbd9a705c43eb68d04685d3b2c813dd4d5704ac
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right now the error message would be:
curl: (35) OpenSSL/3.3.2: error:80000002:system library::No such file or directory

Before it was:
curl: (35) OpenSSL/3.0.8: error:16000069:STORE routines::unregistered scheme

see https://github.com/curl/curl/issues/10702
---
 pkgs/by-name/cu/curlMinimal/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/cu/curlMinimal/package.nix b/pkgs/by-name/cu/curlMinimal/package.nix
index 9d670607d4c3..9548855f7e1a 100644
--- a/pkgs/by-name/cu/curlMinimal/package.nix
+++ b/pkgs/by-name/cu/curlMinimal/package.nix
@@ -163,7 +163,7 @@ stdenv.mkDerivation (finalAttrs: {
       "--without-ca-path"
     ] ++ lib.optionals (!gnutlsSupport && !opensslSupport && !wolfsslSupport && !rustlsSupport) [
       "--without-ssl"
-    ] ++ lib.optionals (rustlsSupport && !stdenv.hostPlatform.isDarwin) [
+    ] ++ lib.optionals ((opensslSupport || rustlsSupport) && !stdenv.hostPlatform.isDarwin) [
       "--with-ca-bundle=/etc/ssl/certs/ca-certificates.crt"
     ] ++ lib.optionals (gnutlsSupport && !stdenv.hostPlatform.isDarwin) [
       "--with-ca-path=/etc/ssl/certs"

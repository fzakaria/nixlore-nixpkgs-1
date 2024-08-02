From: "kpcyrd" <git@rxv.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] curl: fix rustls ca-certificates detection
Date: Fri, 02 Aug 2024 12:02:34 +0000
Message-ID: <331754.patch.aedaa16a2432@nixpkgs.nixlore.dev>
In-Reply-To: <331754@nixpkgs.nixlore.dev>
References: <331754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331754/commits/aedaa16a243234dba42b51bdcb741ddf79e8d8f1
X-GitHub-Login: kpcyrd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/curl/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/tools/networking/curl/default.nix b/pkgs/tools/networking/curl/default.nix
index b06c9b9ecd38..3d34aacb48b3 100644
--- a/pkgs/tools/networking/curl/default.nix
+++ b/pkgs/tools/networking/curl/default.nix
@@ -155,6 +155,8 @@ stdenv.mkDerivation (finalAttrs: {
       "--without-ca-path"
     ] ++ lib.optionals (!gnutlsSupport && !opensslSupport && !wolfsslSupport && !rustlsSupport) [
       "--without-ssl"
+    ] ++ lib.optionals (rustlsSupport && !stdenv.isDarwin) [
+      "--with-ca-bundle=/etc/ssl/certs/ca-certificates.crt"
     ] ++ lib.optionals (gnutlsSupport && !stdenv.isDarwin) [
       "--with-ca-path=/etc/ssl/certs"
     ];

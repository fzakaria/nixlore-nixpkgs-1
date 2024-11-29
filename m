From: "Glen Huang" <me@glenhuang.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ppp: add support for systemd
Date: Fri, 29 Nov 2024 15:34:04 +0000
Message-ID: <360146.patch.e965433e6987@nixpkgs.nixlore.dev>
In-Reply-To: <360146@nixpkgs.nixlore.dev>
References: <360146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360146/commits/e965433e69872b99fe80147f4d34336f30cdddde
X-GitHub-Login: hgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows the use of `up_sdnotify` option.
---
 pkgs/by-name/pp/ppp/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/pp/ppp/package.nix b/pkgs/by-name/pp/ppp/package.nix
index b671e5880c5a..2f880f30d2e2 100644
--- a/pkgs/by-name/pp/ppp/package.nix
+++ b/pkgs/by-name/pp/ppp/package.nix
@@ -6,6 +6,7 @@
 , pkg-config
 , autoreconfHook
 , openssl
+, systemd
 , bash
 , nixosTests
 }:
@@ -25,6 +26,7 @@ stdenv.mkDerivation rec {
     "--localstatedir=/var"
     "--sysconfdir=/etc"
     "--with-openssl=${openssl.dev}"
+    "--enable-systemd"
   ];
 
   nativeBuildInputs = [
@@ -37,6 +39,7 @@ stdenv.mkDerivation rec {
     libxcrypt
     openssl
     bash
+    systemd.dev
   ];
 
   postPatch = ''

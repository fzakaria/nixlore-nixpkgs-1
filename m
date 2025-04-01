From: "Tanya" <tanyaarora1866@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sstp: add CA cert bundle wrapper
Date: Tue, 01 Apr 2025 17:48:08 +0000
Message-ID: <395241.patch.c886ff845605@nixpkgs.nixlore.dev>
In-Reply-To: <395241@nixpkgs.nixlore.dev>
References: <395241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395241/commits/c886ff84560598b3331e8c5d469fabc9a9ecf7b3
X-GitHub-Login: tanya1866
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ss/sstp/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/ss/sstp/package.nix b/pkgs/by-name/ss/sstp/package.nix
index 5a76d5cf4046..49539f23fe36 100644
--- a/pkgs/by-name/ss/sstp/package.nix
+++ b/pkgs/by-name/ss/sstp/package.nix
@@ -7,6 +7,8 @@
   libevent,
   openssl,
   autoreconfHook,
+  makeWrapper,
+  cacert,
 }:
 
 stdenv.mkDerivation {
@@ -34,14 +36,20 @@ stdenv.mkDerivation {
   nativeBuildInputs = [
     pkg-config
     autoreconfHook
+    makeWrapper
   ];
 
   buildInputs = [
     libevent
     openssl
     ppp
+    cacert
   ];
 
+  postInstall = ''
+    wrapProgram $out/sbin/sstpc --add-flags "--ca-cert ${cacert}/etc/ssl/certs/ca-bundle.crt"
+  '';
+
   meta = with lib; {
     description = "SSTP client for Linux";
     homepage = "https://sstp-client.sourceforge.net/";

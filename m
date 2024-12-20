From: "Steffen Vogel" <post@steffenvogel.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] ppp: add systemd sd-notify support
Date: Fri, 20 Dec 2024 21:55:28 +0000
Message-ID: <366940.patch.899053142435@nixpkgs.nixlore.dev>
In-Reply-To: <366940@nixpkgs.nixlore.dev>
References: <366940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366940/commits/899053142435b39cd76e8d030731cb5f6c268812
X-GitHub-Login: stv0g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pp/ppp/package.nix | 17 ++++++++++-------
 1 file changed, 10 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/pp/ppp/package.nix b/pkgs/by-name/pp/ppp/package.nix
index 83ccf65a19b1..cb2452bff04c 100644
--- a/pkgs/by-name/pp/ppp/package.nix
+++ b/pkgs/by-name/pp/ppp/package.nix
@@ -1,14 +1,15 @@
 {
-  lib,
-  stdenv,
+  autoreconfHook,
+  bash,
   fetchFromGitHub,
+  lib,
   libpcap,
   libxcrypt,
-  pkg-config,
-  autoreconfHook,
-  openssl,
-  bash,
   nixosTests,
+  openssl,
+  pkg-config,
+  stdenv,
+  systemdMinimal,
 }:
 
 stdenv.mkDerivation rec {
@@ -26,6 +27,7 @@ stdenv.mkDerivation rec {
     "--localstatedir=/var"
     "--sysconfdir=/etc"
     "--with-openssl=${openssl.dev}"
+    "--enable-systemd"
   ];
 
   nativeBuildInputs = [
@@ -34,10 +36,11 @@ stdenv.mkDerivation rec {
   ];
 
   buildInputs = [
+    bash
     libpcap
     libxcrypt
     openssl
-    bash
+    systemdMinimal
   ];
 
   postPatch = ''

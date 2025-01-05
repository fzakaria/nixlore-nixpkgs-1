From: "Chlorodose" <chlorodose@chlorodose.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ppp: add systemd support
Date: Sun, 05 Jan 2025 01:12:50 +0000
Message-ID: <371022.patch.cc60321e0201@nixpkgs.nixlore.dev>
In-Reply-To: <371022@nixpkgs.nixlore.dev>
References: <371022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371022/commits/cc60321e020179347ebd8a5f57bb25c59d0e4bd6
X-GitHub-Login: lilith-aster
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pp/ppp/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/pp/ppp/package.nix b/pkgs/by-name/pp/ppp/package.nix
index b671e5880c5a..d36b0a02d5a2 100644
--- a/pkgs/by-name/pp/ppp/package.nix
+++ b/pkgs/by-name/pp/ppp/package.nix
@@ -8,6 +8,7 @@
 , openssl
 , bash
 , nixosTests
+, systemd
 }:
 
 stdenv.mkDerivation rec {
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
+    systemd
   ];
 
   postPatch = ''

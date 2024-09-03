From: =?utf-8?q?=C3=93lafur_Bjarki_Bogason?= <olafur@genkiinstruments.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] make age-plugin-fido2-hmac work on darwin
Date: Tue, 03 Sep 2024 17:37:53 +0000
Message-ID: <339299.patch.8c507882d3c9@nixpkgs.nixlore.dev>
In-Reply-To: <339299@nixpkgs.nixlore.dev>
References: <339299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339299/commits/8c507882d3c99855e042c7b2c1e66a57d578beec
X-GitHub-Login: multivac61
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ag/age-plugin-fido2-hmac/package.nix      | 36 +++++++++++++------
 1 file changed, 26 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/ag/age-plugin-fido2-hmac/package.nix b/pkgs/by-name/ag/age-plugin-fido2-hmac/package.nix
index 209bc1a24728..eec840ef2197 100644
--- a/pkgs/by-name/ag/age-plugin-fido2-hmac/package.nix
+++ b/pkgs/by-name/ag/age-plugin-fido2-hmac/package.nix
@@ -1,10 +1,27 @@
-{ lib
-, buildGoModule
-, fetchFromGitHub
-, libfido2
-, stdenv
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  stdenv,
+  libfido2,
+  openssl,
+  libcbor
 }:
+let
+  darwin_arch = if stdenv.hostPlatform.system == "aarch64-darwin" then "arm64" else "amd64";
+  darwin_configure = ''
+    chmod -R +w vendor/github.com/keys-pub/go-libfido2
+    cat << EOF > vendor/github.com/keys-pub/go-libfido2/fido2_static_${darwin_arch}.go
+    package libfido2
 
+    /*
+    #cgo darwin LDFLAGS: -framework CoreFoundation -framework IOKit -L${lib.getLib openssl}/lib -L${lib.getLib libcbor}/lib -lfido2
+    #cgo darwin CFLAGS: -I${libfido2.dev}/include -I${openssl.dev}/include
+    */
+    import "C"
+    EOF
+  '';
+in
 buildGoModule rec {
   pname = "age-plugin-fido2-hmac";
   version = "0.2.3";
@@ -18,11 +35,11 @@ buildGoModule rec {
 
   vendorHash = "sha256-h4/tyq9oZt41IfRJmmsLHUpJiPJ7YuFu59ccM7jHsFo=";
 
-  ldflags = [ "-s" "-w" ];
+  ldflags = [ "-s" "-w" "-X main.version=v${version}" ];
 
-  buildInputs = [
-    libfido2
-  ];
+  buildInputs = [ libfido2 ];
+
+  postConfigure = lib.optional stdenv.isDarwin darwin_configure;
 
   meta = with lib; {
     description = "Age plugin to encrypt files with fido2 tokens using the hmac-secret extension and non-discoverable credentials";
@@ -30,6 +47,5 @@ buildGoModule rec {
     license = licenses.mit;
     maintainers = with maintainers; [ matthewcroughan ];
     mainProgram = "age-plugin-fido2-hmac";
-    broken = stdenv.isDarwin;
   };
 }

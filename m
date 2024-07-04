From: "Lin Xianyi" <iynaix@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] evil-winrm: add support for ssl legacy provider
Date: Thu, 04 Jul 2024 10:19:36 +0000
Message-ID: <324530.patch.2d0240e3893c@nixpkgs.nixlore.dev>
In-Reply-To: <324530@nixpkgs.nixlore.dev>
References: <324530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324530/commits/2d0240e3893cca5ec9c721c853c738d67653204c
X-GitHub-Login: iynaix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ev/evil-winrm/package.nix | 42 +++++++++++++++++++-------
 1 file changed, 31 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/ev/evil-winrm/package.nix b/pkgs/by-name/ev/evil-winrm/package.nix
index b8e88e1db9eb..b301bdf86f75 100644
--- a/pkgs/by-name/ev/evil-winrm/package.nix
+++ b/pkgs/by-name/ev/evil-winrm/package.nix
@@ -1,10 +1,30 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, makeWrapper
-, bundlerEnv
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  makeWrapper,
+  bundlerEnv,
+  writeText,
+  sslLegacyProvider ? false,
 }:
+let
+  openssl_conf = writeText "openssl.conf" ''
+    openssl_conf = openssl_init
 
+    [openssl_init]
+    providers = provider_sect
+
+    [provider_sect]
+    default = default_sect
+    legacy = legacy_sect
+
+    [default_sect]
+    activate = 1
+
+    [legacy_sect]
+    activate = 1
+  '';
+in
 stdenv.mkDerivation rec {
   pname = "evil-winrm";
   version = "3.5";
@@ -23,19 +43,19 @@ stdenv.mkDerivation rec {
     gemset = ./gemset.nix;
   };
 
-  nativeBuildInputs = [
-    makeWrapper
-  ];
+  nativeBuildInputs = [ makeWrapper ];
 
-  buildInputs = [
-    env.wrappedRuby
-  ];
+  buildInputs = [ env.wrappedRuby ];
 
   installPhase = ''
     mkdir -p $out/bin
     cp evil-winrm.rb $out/bin/evil-winrm
   '';
 
+  postFixup = lib.optionalString sslLegacyProvider ''
+    wrapProgram $out/bin/evil-winrm --prefix OPENSSL_CONF : "${openssl_conf}"
+  '';
+
   meta = with lib; {
     description = "WinRM shell for hacking/pentesting";
     mainProgram = "evil-winrm";

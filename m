From: "Michael Adler" <therisen06@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] age-plugin-yubikey: fix loading libpcsclite_real.so.1
Date: Mon, 06 May 2024 12:33:45 +0000
Message-ID: <309552.patch.13fabb6f0a73@nixpkgs.nixlore.dev>
In-Reply-To: <309552@nixpkgs.nixlore.dev>
References: <309552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309552/commits/13fabb6f0a73982520b85a52d12873d6a6a2fdc4
X-GitHub-Login: michaeladler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running `age-plugin-yubikey --list-all` currently results in the following error:

loading "libpcsclite_real.so.1" failed: libpcsclite_real.so.1: cannot open shared object file: No such file or directory

This is issue is resolved by this commit.
---
 pkgs/tools/security/age-plugin-yubikey/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/tools/security/age-plugin-yubikey/default.nix b/pkgs/tools/security/age-plugin-yubikey/default.nix
index 0942848e02e5..03c13b57c4c5 100644
--- a/pkgs/tools/security/age-plugin-yubikey/default.nix
+++ b/pkgs/tools/security/age-plugin-yubikey/default.nix
@@ -1,5 +1,6 @@
 { lib
 , stdenv
+, makeWrapper
 , rustPlatform
 , fetchFromGitHub
 , pkg-config
@@ -24,6 +25,7 @@ rustPlatform.buildRustPackage rec {
   cargoHash = "sha256-5qmwCcrhDkJlyeTS+waMiTxro1HjMHiQE5Ds/4sVpx4=";
 
   nativeBuildInputs = [
+    makeWrapper
     pkg-config
   ];
 
@@ -37,6 +39,11 @@ rustPlatform.buildRustPackage rec {
     PCSC
   ];
 
+  postInstall = lib.optionalString stdenv.isLinux ''
+    wrapProgram $out/bin/age-plugin-yubikey \
+      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ pcsclite ]} \
+  '';
+
   meta = with lib; {
     description = "YubiKey plugin for age";
     mainProgram = "age-plugin-yubikey";

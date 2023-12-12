From: "div72" <noreply@div72.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gridcoin-research: patch scrypt assembly to not use macros
Date: Tue, 12 Dec 2023 10:31:46 +0000
Message-ID: <273743.patch.a97d53731b0a@nixpkgs.nixlore.dev>
In-Reply-To: <273743@nixpkgs.nixlore.dev>
References: <273743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273743/commits/a97d53731b0a18e4c4f5248965632624f1453c6c
X-GitHub-Login: div72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LLVM Assembler on x86_64 Darwin hosts can choke on macros in the scrypt
assembly. Use a perl script to resolve macros before compiling.
---
 .../blockchains/gridcoin-research/default.nix            | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/applications/blockchains/gridcoin-research/default.nix b/pkgs/applications/blockchains/gridcoin-research/default.nix
index 6b9ff5aea98d..5ac8d6e2534e 100644
--- a/pkgs/applications/blockchains/gridcoin-research/default.nix
+++ b/pkgs/applications/blockchains/gridcoin-research/default.nix
@@ -16,6 +16,7 @@
 , libtool
 , miniupnpc
 , hexdump
+, perl
 }:
 
 stdenv.mkDerivation rec {
@@ -35,6 +36,8 @@ stdenv.mkDerivation rec {
     autoreconfHook
     libtool
     hexdump
+  ] ++ lib.optionals stdenv.isDarwin [
+    perl
   ];
 
   buildInputs = [
@@ -49,6 +52,12 @@ stdenv.mkDerivation rec {
     curl
   ];
 
+  patchPhase = lib.optionalString stdenv.isDarwin ''
+    cd src/
+    ../contrib/nomacro.pl
+    cd ..
+  '';
+
   configureFlags = [
     "--with-gui=qt5"
     "--with-qt-bindir=${qtbase.dev}/bin:${qttools.dev}/bin"

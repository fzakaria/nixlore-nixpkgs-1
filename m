From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fpc: disable PIE hardening
Date: Sat, 29 Mar 2025 23:21:55 +0000
Message-ID: <394464.patch.be528426ddca@nixpkgs.nixlore.dev>
In-Reply-To: <394464@nixpkgs.nixlore.dev>
References: <394464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394464/commits/be528426ddcacc10bf785ab577ba8e005ac1f209
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails with the usual error:

ld: fpmake.o: relocation R_X86_64_32S against `.bss.n_u_$p$fpmake_$$_p' can not be used when making a PIE object; recompile with -fPIE
ld: failed to set dynamic section sizes: bad value

The build system is hard to decipher, so just disable PIE for now.
---
 pkgs/development/compilers/fpc/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/compilers/fpc/default.nix b/pkgs/development/compilers/fpc/default.nix
index 6b8fa48511c0..d5167b52a700 100644
--- a/pkgs/development/compilers/fpc/default.nix
+++ b/pkgs/development/compilers/fpc/default.nix
@@ -77,6 +77,9 @@ stdenv.mkDerivation rec {
     "FPC=${startFPC}/bin/fpc"
   ];
 
+  # disabled by default in fpcsrc/compiler/llvm/agllvm.pas
+  hardeningDisable = [ "pie" ];
+
   installFlags = [ "INSTALL_PREFIX=\${out}" ];
 
   postInstall = ''

From: "Rebecca Kelly" <bk@ancilla.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnupg: move env vars to `env.`
Date: Thu, 27 Mar 2025 12:53:07 +0000
Message-ID: <393717.patch.f27be6eaa73d@nixpkgs.nixlore.dev>
In-Reply-To: <393717@nixpkgs.nixlore.dev>
References: <393717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393717/commits/f27be6eaa73d1d006cb640604cd58e04edfd1262
X-GitHub-Login: ToxicFrog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes an issue where it no longer builds if you use stdenvAdapters.withCFlags.

Signed-off-by: Rebecca Kelly <bk@ancilla.ca>
---
 pkgs/tools/security/gnupg/24.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/security/gnupg/24.nix b/pkgs/tools/security/gnupg/24.nix
index f4c7b56d5d1e..80776bb58ab4 100644
--- a/pkgs/tools/security/gnupg/24.nix
+++ b/pkgs/tools/security/gnupg/24.nix
@@ -110,7 +110,7 @@ stdenv.mkDerivation rec {
       sed -i 's,"libpcsclite\.so[^"]*","${lib.getLib pcsclite}/lib/libpcsclite.so",g' scd/scdaemon.c
     '';
 
-  NIX_CFLAGS_COMPILE = lib.optionalString stdenv.hostPlatform.isDarwin "-Wno-implicit-function-declaration";
+  env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.hostPlatform.isDarwin "-Wno-implicit-function-declaration";
 
   configureFlags =
     [

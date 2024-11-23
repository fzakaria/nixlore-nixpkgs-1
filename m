From: "Steffen Vogel" <post@steffenvogel.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tpm2-openssl: use nix-update-script
Date: Sat, 23 Nov 2024 17:10:36 +0000
Message-ID: <358504.patch.243a3f5f05c7@nixpkgs.nixlore.dev>
In-Reply-To: <358504@nixpkgs.nixlore.dev>
References: <358504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358504/commits/243a3f5f05c72da0cd1cba8602116570f5dfd83c
X-GitHub-Login: stv0g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tp/tpm2-openssl/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/tp/tpm2-openssl/package.nix b/pkgs/by-name/tp/tpm2-openssl/package.nix
index ee94b18c8068..48c04e25fb4f 100644
--- a/pkgs/by-name/tp/tpm2-openssl/package.nix
+++ b/pkgs/by-name/tp/tpm2-openssl/package.nix
@@ -4,6 +4,7 @@
   autoreconfHook,
   fetchFromGitHub,
   autoconf-archive,
+  nix-update-script,
   pkg-config,
   openssl,
   tpm2-tss,
@@ -36,6 +37,8 @@ stdenv.mkDerivation (finalAttrs: {
     echo ${finalAttrs.version} > VERSION
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = with lib; {
     description = "OpenSSL Provider for TPM2 integration";
     homepage = "https://github.com/tpm2-software/tpm2-openssl";

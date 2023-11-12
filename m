From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wolfssl: fix builds on non-x86, non-asm platforms
Date: Sun, 12 Nov 2023 01:59:45 +0000
Message-ID: <266950.patch.39f2b98bf26a@nixpkgs.nixlore.dev>
In-Reply-To: <266950@nixpkgs.nixlore.dev>
References: <266950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266950/commits/39f2b98bf26aed5ccc51dc47264dd0b3efde60d6
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously this expression implicitly assumed that the only non-asm
platforms were x86_32.  This commit corrects that.
---
 pkgs/development/libraries/wolfssl/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/libraries/wolfssl/default.nix b/pkgs/development/libraries/wolfssl/default.nix
index ceb5bf0303b8..49c82d9f3fe2 100644
--- a/pkgs/development/libraries/wolfssl/default.nix
+++ b/pkgs/development/libraries/wolfssl/default.nix
@@ -54,10 +54,13 @@ stdenv.mkDerivation (finalAttrs: {
     # Increase TLS session cache from 33 sessions to 20k.
     "--enable-bigcache"
 
+  ] ++ lib.optionals (stdenv.hostPlatform.isx86_64) [
     # Use WolfSSL's Single Precision Math with timing-resistant cryptography.
     "--enable-sp=yes${lib.optionalString (stdenv.hostPlatform.isx86_64 || stdenv.hostPlatform.isAarch) ",asm"}"
     "--enable-sp-math-all"
+  ] ++ [
     "--enable-harden"
+
   ] ++ lib.optionals (stdenv.hostPlatform.isx86_64) [
     # Enable AVX/AVX2/AES-NI instructions, gated by runtime detection via CPUID.
     "--enable-intelasm"

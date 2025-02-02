From: "midnightveil" <midnight@trainwit.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] stdenv: disable hardening for embedded (kernel=none) targets
Date: Sun, 02 Feb 2025 13:56:06 +0000
Message-ID: <378825.patch.8545b2e594c8@nixpkgs.nixlore.dev>
In-Reply-To: <378825@nixpkgs.nixlore.dev>
References: <378825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378825/commits/8545b2e594c8d8a82dfe248e186e980f99a8f272
X-GitHub-Login: midnightveil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A very partial fix for [#18995]. This should make the relatively
common case of embedded targets Just Work™, since these systems rarely
are setup in the standard way.

I've often seen __stack__chk failures when building for embedded systems,
enabling this should make these architectures usable without needing
to do crimes in nix shells / build environments.

[#18995]: https://github.com/NixOS/nixpkgs/issues/18995
---
 pkgs/stdenv/generic/make-derivation.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
index 2e0322970289..f1081ce4bbcc 100644
--- a/pkgs/stdenv/generic/make-derivation.nix
+++ b/pkgs/stdenv/generic/make-derivation.nix
@@ -451,7 +451,7 @@ else let
       inherit enableParallelBuilding;
       enableParallelChecking = attrs.enableParallelChecking or true;
       enableParallelInstalling = attrs.enableParallelInstalling or true;
-    } // optionalAttrs (hardeningDisable != [] || hardeningEnable != [] || stdenv.hostPlatform.isMusl) {
+    } // optionalAttrs (hardeningDisable != [] || hardeningEnable != [] || stdenv.hostPlatform.isMusl || stdenv.hostPlatform.isNone) {
       NIX_HARDENING_ENABLE = builtins.concatStringsSep " " enabledHardeningOptions;
     } // optionalAttrs (stdenv.hostPlatform.isx86_64 && stdenv.hostPlatform ? gcc.arch) {
       requiredSystemFeatures = attrs.requiredSystemFeatures or [] ++ [ "gccarch-${stdenv.hostPlatform.gcc.arch}" ];

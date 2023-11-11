From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskell-modules/generic-builder.nix: set `NIX_LDFLAGS` at the top level
Date: Sat, 11 Nov 2023 15:46:58 +0000
Message-ID: <266878.patch.b974b808a027@nixpkgs.nixlore.dev>
In-Reply-To: <266878@nixpkgs.nixlore.dev>
References: <266878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266878/commits/b974b808a02737b698496434dea05f44a1990001
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a follow-up PR to #266172 to address the feedback left by
@sternenseemann regarding `env`.

Rebuilds on staging-next #263535 should be limited if there are any.
---
 pkgs/development/haskell-modules/generic-builder.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
index 6cfd92fb4307..f8d8133ec28b 100644
--- a/pkgs/development/haskell-modules/generic-builder.nix
+++ b/pkgs/development/haskell-modules/generic-builder.nix
@@ -816,7 +816,7 @@ stdenv.mkDerivation ({
 # Works around https://github.com/NixOS/nixpkgs/issues/166205.
 # This can be dropped once a fix has been committed to cc-wrapper.
 // lib.optionalAttrs (stdenv.cc.isClang && stdenv.cc.libcxx != null) {
-  env.NIX_LDFLAGS = "-l${stdenv.cc.libcxx.cxxabi.libName}";
+  NIX_LDFLAGS = "-l${stdenv.cc.libcxx.cxxabi.libName}";
 }
 )
 )

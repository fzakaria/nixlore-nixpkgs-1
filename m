From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 087/100] ld64: drop libunwind as a dependency
Date: Thu, 10 Oct 2024 22:38:37 +0000
Message-ID: <347814.patch.1c1774806d50@nixpkgs.nixlore.dev>
In-Reply-To: <347814@nixpkgs.nixlore.dev>
References: <347814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347814/commits/1c1774806d50fd444c67ff65d6cacd6171c7b992
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libunwind is included in the SDK, so it’s no longer necessary to include
it as an explicit dependency.
---
 pkgs/by-name/ld/ld64/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/ld/ld64/package.nix b/pkgs/by-name/ld/ld64/package.nix
index b715aa5a35eb..69613207af25 100644
--- a/pkgs/by-name/ld/ld64/package.nix
+++ b/pkgs/by-name/ld/ld64/package.nix
@@ -5,7 +5,6 @@
   fetchurl,
   darwin,
   libtapi,
-  libunwind,
   llvm,
   meson,
   ninja,
@@ -146,7 +145,6 @@ stdenv.mkDerivation (finalAttrs: {
     [
       libtapi
       llvm
-      libunwind
       openssl
       xar
     ]

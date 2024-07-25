From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mkDerivation: don't override meta.position
Date: Thu, 25 Jul 2024 13:04:46 +0000
Message-ID: <329900.patch.a109594602f1@nixpkgs.nixlore.dev>
In-Reply-To: <329900@nixpkgs.nixlore.dev>
References: <329900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329900/commits/a109594602f13f55bb308168aebfd0bc1a61631d
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows derivation to set it manually, which various builders and wrappers do
---
 pkgs/stdenv/generic/check-meta.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
index 502343f01fb3..ec82fe8cad06 100644
--- a/pkgs/stdenv/generic/check-meta.nix
+++ b/pkgs/stdenv/generic/check-meta.nix
@@ -483,7 +483,7 @@ let
     }
     // attrs.meta or { }
     # Fill `meta.position` to identify the source location of the package.
-    // optionalAttrs (pos != null) {
+    // optionalAttrs (pos != null && !attrs ? meta.position) {
       position = pos.file + ":" + toString pos.line;
     } // {
       # Expose the result of the checks for everyone to see.

From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/50] cargo-geiger: migrate to new apple-sdk pattern
Date: Wed, 13 Nov 2024 01:03:15 +0000
Message-ID: <355564.patch.c0852a6d6cda@nixpkgs.nixlore.dev>
In-Reply-To: <355564@nixpkgs.nixlore.dev>
References: <355564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355564/commits/c0852a6d6cdac0c2f0872f5357b6ea5ad1870f05
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-geiger/package.nix | 15 ++-------------
 1 file changed, 2 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/ca/cargo-geiger/package.nix b/pkgs/by-name/ca/cargo-geiger/package.nix
index a4949a62e3f0..a32ea25e5da7 100644
--- a/pkgs/by-name/ca/cargo-geiger/package.nix
+++ b/pkgs/by-name/ca/cargo-geiger/package.nix
@@ -6,8 +6,6 @@
   pkg-config,
   openssl,
   # darwin dependencies
-  darwin,
-  libiconv,
   curl,
 }:
 
@@ -31,17 +29,8 @@ rustPlatform.buildRustPackage rec {
 
   patches = [ ./allow-warnings.patch ];
 
-  buildInputs =
-    [ openssl ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin (
-      with darwin.apple_sdk.frameworks;
-      [
-        CoreFoundation
-        Security
-        libiconv
-        curl
-      ]
-    );
+  buildInputs = [ openssl ] ++ lib.optionals stdenv.hostPlatform.isDarwin [ curl ];
+
   nativeBuildInputs =
     [ pkg-config ]
     # curl-sys wants to run curl-config on darwin

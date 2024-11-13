From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/50] cargo-raze: migrate to new apple-sdk pattern
Date: Wed, 13 Nov 2024 01:03:21 +0000
Message-ID: <355564.patch.cbf47b7dc447@nixpkgs.nixlore.dev>
In-Reply-To: <355564@nixpkgs.nixlore.dev>
References: <355564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355564/commits/cbf47b7dc4470e7786f390b96a2e5f30180ef3e8
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-raze/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/ca/cargo-raze/package.nix b/pkgs/by-name/ca/cargo-raze/package.nix
index ca381ef562dd..b535914fff53 100644
--- a/pkgs/by-name/ca/cargo-raze/package.nix
+++ b/pkgs/by-name/ca/cargo-raze/package.nix
@@ -7,7 +7,6 @@
   curl,
   libgit2,
   openssl,
-  darwin,
 }:
 let
   version = "0.16.1";
@@ -36,7 +35,7 @@ rustPlatform.buildRustPackage {
     libgit2
     openssl
     curl
-  ] ++ lib.optional stdenv.hostPlatform.isDarwin darwin.apple_sdk.frameworks.Security;
+  ];
 
   preCheck = lib.optionalString stdenv.hostPlatform.isDarwin ''
     # Darwin issue: Os { code: 24, kind: Uncategorized, message: "Too many open files" }

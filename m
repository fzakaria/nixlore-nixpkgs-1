From: "Eddie Garcia" <jinyx007@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vector: add dependency for darwin builds
Date: Wed, 05 Feb 2025 17:07:38 +0000
Message-ID: <379658.patch.e19314990d03@nixpkgs.nixlore.dev>
In-Reply-To: <379658@nixpkgs.nixlore.dev>
References: <379658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379658/commits/e19314990d03f743f31ce49194ab54e75a8a8f2a
X-GitHub-Login: JinxCappa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add zlib to buildInputs in order to successfully build for darwin targets
---
 pkgs/by-name/ve/vector/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ve/vector/package.nix b/pkgs/by-name/ve/vector/package.nix
index 05248b13949b..45bd3e035d79 100644
--- a/pkgs/by-name/ve/vector/package.nix
+++ b/pkgs/by-name/ve/vector/package.nix
@@ -20,6 +20,7 @@
   nixosTests,
   nix-update-script,
   darwin,
+  zlib,
 }:
 
 let
@@ -62,6 +63,7 @@ rustPlatform.buildRustPackage {
       rust-jemalloc-sys
       libiconv
       coreutils
+      zlib
     ];
 
   # Rust 1.80.0 introduced the unexepcted_cfgs lint, which requires crates to allowlist custom cfg options that they inspect.

From: "Adrien Cosson" <ad.cosson@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] git-stack: add zlib to build input to fix darwin build
Date: Tue, 24 Jun 2025 14:13:36 +0000
Message-ID: <419580.patch.33a58d8c54ea@nixpkgs.nixlore.dev>
In-Reply-To: <419580@nixpkgs.nixlore.dev>
References: <419580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419580/commits/33a58d8c54ea8716c9c0a1553d226631fd11ce5a
X-GitHub-Login: AdrienCos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The version 0.10.18 of the package, introduced in 25.05, broke the build
for `darwin` systems, due to a missing dependency on `zlib.h`.

Inspired by https://github.com/NixOS/nixpkgs/pull/366745
---
 pkgs/by-name/gi/git-stack/package.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/gi/git-stack/package.nix b/pkgs/by-name/gi/git-stack/package.nix
index af3c00c1beb1..a2df91c38d2c 100644
--- a/pkgs/by-name/gi/git-stack/package.nix
+++ b/pkgs/by-name/gi/git-stack/package.nix
@@ -4,8 +4,9 @@
   rustPlatform,
   testers,
   git-stack,
+  stdenv,
+  zlib,
 }:
-
 rustPlatform.buildRustPackage rec {
   pname = "git-stack";
   version = "0.10.19";
@@ -27,6 +28,12 @@ rustPlatform.buildRustPackage rec {
     package = git-stack;
   };
 
+  buildInputs =
+    [ ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      zlib
+    ];
+
   meta = {
     description = "Stacked branch management for Git";
     homepage = "https://github.com/gitext-rs/git-stack";

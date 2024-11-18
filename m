From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nix-init: remove unnecessary darwin sdk
Date: Mon, 18 Nov 2024 15:14:41 +0000
Message-ID: <356985.patch.ee2d6d1ea425@nixpkgs.nixlore.dev>
In-Reply-To: <356985@nixpkgs.nixlore.dev>
References: <356985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356985/commits/ee2d6d1ea42554489bebb56e1c2ccc1665c11016
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nix-init: remove outdated input

Co-authored-by: uncenter <47499684+uncenter@users.noreply.github.com>
---
 pkgs/by-name/ni/nix-init/package.nix | 24 ++++++++----------------
 1 file changed, 8 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/ni/nix-init/package.nix b/pkgs/by-name/ni/nix-init/package.nix
index 510fa3c47c2e..7f5355789016 100644
--- a/pkgs/by-name/ni/nix-init/package.nix
+++ b/pkgs/by-name/ni/nix-init/package.nix
@@ -12,7 +12,6 @@
   zlib,
   zstd,
   stdenv,
-  darwin,
   spdx-license-list-data,
   nix,
   nurl,
@@ -47,21 +46,14 @@ rustPlatform.buildRustPackage rec {
     pkg-config
   ];
 
-  buildInputs =
-    [
-      bzip2
-      curl
-      libgit2
-      openssl
-      zlib
-      zstd
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [
-      darwin.apple_sdk.frameworks.Security
-    ]
-    ++ lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64) [
-      darwin.apple_sdk.frameworks.CoreFoundation
-    ];
+  buildInputs = [
+    bzip2
+    curl
+    libgit2
+    openssl
+    zlib
+    zstd
+  ];
 
   buildNoDefaultFeatures = true;
 

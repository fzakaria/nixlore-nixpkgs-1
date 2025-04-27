From: "awwpotato" <awwpotato@voidq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] starship: remove darwin sdks
Date: Sun, 27 Apr 2025 19:26:11 +0000
Message-ID: <402347.patch.e937cba9afe6@nixpkgs.nixlore.dev>
In-Reply-To: <402347@nixpkgs.nixlore.dev>
References: <402347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402347/commits/e937cba9afe6cd896b785496cdd78412c616f1e8
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 38ec78315b716e247b72f4f4140a157df856cefb)
---
 pkgs/tools/misc/starship/default.nix | 15 ++-------------
 pkgs/top-level/all-packages.nix      |  4 +---
 2 files changed, 3 insertions(+), 16 deletions(-)

diff --git a/pkgs/tools/misc/starship/default.nix b/pkgs/tools/misc/starship/default.nix
index dc1affff975b..efbc1d3e1b14 100644
--- a/pkgs/tools/misc/starship/default.nix
+++ b/pkgs/tools/misc/starship/default.nix
@@ -5,11 +5,9 @@
   rustPlatform,
   installShellFiles,
   cmake,
+  writableTmpDirAsHomeHook,
   git,
   nixosTests,
-  Security,
-  Foundation,
-  Cocoa,
   buildPackages,
 }:
 
@@ -29,16 +27,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     cmake
   ];
 
-  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
-    Security
-    Foundation
-    Cocoa
-  ];
-
-  NIX_LDFLAGS = lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64) [
-    "-framework"
-    "AppKit"
-  ];
+  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [ writableTmpDirAsHomeHook ];
 
   # tries to access HOME only in aarch64-darwin environment when building mac-notification-sys
   preBuild = lib.optionalString (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) ''
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 50773b6cab1c..21575a571ecd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14707,9 +14707,7 @@ with pkgs;
 
   scheherazade-new = callPackage ../data/fonts/scheherazade { };
 
-  starship = callPackage ../tools/misc/starship {
-    inherit (darwin.apple_sdk.frameworks) Security Foundation Cocoa;
-  };
+  starship = callPackage ../tools/misc/starship { };
 
   inherit (callPackages ../data/fonts/gdouros { })
     aegan

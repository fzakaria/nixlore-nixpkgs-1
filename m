From: "Justin Restivo" <justin@restivo.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lstr: add DieracDelta as maintainer; slim derivation
Date: Wed, 18 Jun 2025 14:35:55 +0000
Message-ID: <417874.patch.413bf93528a9@nixpkgs.nixlore.dev>
In-Reply-To: <417874@nixpkgs.nixlore.dev>
References: <417874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417874/commits/413bf93528a909ed597f29ef3fd47551fbbb4858
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out we don't need `libgit2` or `zlib` and can use `openssl.dev` instead of the main derivation.

Co-authored-by: Philip Taron <philip.taron@gmail.com>
---
 pkgs/by-name/ls/lstr/package.nix | 13 +++++--------
 1 file changed, 5 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/ls/lstr/package.nix b/pkgs/by-name/ls/lstr/package.nix
index 6d9a25de4fe8..e412a55f7714 100644
--- a/pkgs/by-name/ls/lstr/package.nix
+++ b/pkgs/by-name/ls/lstr/package.nix
@@ -5,10 +5,8 @@
   fetchFromGitHub,
   pkg-config,
   gitMinimal,
-  libgit2,
   openssl,
   versionCheckHook,
-  zlib,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -26,11 +24,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   nativeBuildInputs = [ pkg-config ];
 
-  buildInputs = [
-    libgit2
-    openssl
-    zlib
-  ];
+  buildInputs = [ (lib.getDev openssl) ];
 
   nativeCheckInputs = [ gitMinimal ];
 
@@ -43,7 +37,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     homepage = "https://github.com/bgreenwell/lstr";
     changelog = "https://github.com/bgreenwell/lstr/blob/v${finalAttrs.version}/CHANGELOG.md";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ philiptaron ];
+    maintainers = with lib.maintainers; [
+      DieracDelta
+      philiptaron
+    ];
     mainProgram = "lstr";
   };
 })

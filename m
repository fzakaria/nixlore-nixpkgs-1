From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Switch to gitMinimal
Date: Sat, 29 Mar 2025 01:53:11 +0000
Message-ID: <394165.patch.c83f2d45a35b@nixpkgs.nixlore.dev>
In-Reply-To: <394165@nixpkgs.nixlore.dev>
References: <394165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394165/commits/c83f2d45a35b29738564bc0aabc6534e7cd3ebc0
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add gitMinimal to nativebuildinputs

Add missing zlib for darwin.

Add zlib to attributes
---
 pkgs/by-name/am/amp/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/am/amp/package.nix b/pkgs/by-name/am/amp/package.nix
index 6381248a33bc..33af358c01ae 100644
--- a/pkgs/by-name/am/amp/package.nix
+++ b/pkgs/by-name/am/amp/package.nix
@@ -10,7 +10,8 @@
   libgit2,
   curl,
   writableTmpDirAsHomeHook,
-  git,
+  gitMinimal,
+  zlib,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -31,12 +32,13 @@ rustPlatform.buildRustPackage rec {
     cmake
     pkg-config
     python3
-    git
+    gitMinimal
   ];
   buildInputs = [
     openssl
     xorg.libxcb
     libgit2
+    zlib
   ];
 
   nativeCheckInputs = [

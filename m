From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spades: unbreak on darwin
Date: Wed, 03 Jul 2024 22:34:47 +0000
Message-ID: <324430.patch.b98d427bb9fa@nixpkgs.nixlore.dev>
In-Reply-To: <324430@nixpkgs.nixlore.dev>
References: <324430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324430/commits/b98d427bb9fa5b8556e30c96d3fbfe8e7a745fee
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spades/package.nix | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/sp/spades/package.nix b/pkgs/by-name/sp/spades/package.nix
index 8ec4b71400d5..b390524f718c 100644
--- a/pkgs/by-name/sp/spades/package.nix
+++ b/pkgs/by-name/sp/spades/package.nix
@@ -53,6 +53,8 @@ stdenv.mkDerivation (finalAttrs: {
     readline
   ];
 
+  env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.isDarwin "-faligned-allocation";
+
   doCheck = true;
 
   strictDeps = true;
@@ -63,12 +65,8 @@ stdenv.mkDerivation (finalAttrs: {
     downloadPage = "https://github.com/ablab/spades";
     homepage = "http://ablab.github.io/spades";
     license = lib.licenses.gpl2Only;
-    platforms = [
-      "aarch64-linux"
-      "x86_64-linux"
-      "x86_64-darwin"
-    ];
+    platforms = lib.platforms.unix;
     maintainers = with lib.maintainers; [ bzizou ];
-    broken = stdenv.hostPlatform.isMusl && stdenv.isDarwin;
+    broken = stdenv.hostPlatform.isMusl;
   };
 })

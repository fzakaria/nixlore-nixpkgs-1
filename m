From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] miniupnpc: 2.3.3 -> 2.3.5
Date: Fri, 11 Dec 2026 20:00:43 +0000
Message-ID: <600991.patch.28607b0785e4@nixpkgs.nixlore.dev>
In-Reply-To: <600991@nixpkgs.nixlore.dev>
References: <600991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600991/commits/28607b0785e4f149450cc3d9413fb64a5d3c6516
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 pkgs/by-name/mi/miniupnpc/package.nix | 14 ++------------
 1 file changed, 2 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/mi/miniupnpc/package.nix b/pkgs/by-name/mi/miniupnpc/package.nix
index 8c4644f109e1..5152c6da5ac2 100644
--- a/pkgs/by-name/mi/miniupnpc/package.nix
+++ b/pkgs/by-name/mi/miniupnpc/package.nix
@@ -10,27 +10,17 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "miniupnpc";
-  version = "2.3.3";
+  version = "2.3.5";
 
   src = fetchFromGitHub {
     owner = "miniupnp";
     repo = "miniupnp";
     tag = "miniupnpc_${lib.replaceStrings [ "." ] [ "_" ] finalAttrs.version}";
-    hash = "sha256-8EWchUppW4H2kEUCGBXIk1meARJj2usKKO5gFYPoW3s=";
+    hash = "sha256-GbxRlYguf79AE1unfgPLGAXOgRbjL9h9h7rghyoBKc8=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/miniupnpc";
 
-  patches = [
-    # fix missing include
-    # remove on next release
-    (fetchpatch {
-      url = "https://github.com/miniupnp/miniupnp/commit/e263ab6f56c382e10fed31347ec68095d691a0e8.patch";
-      hash = "sha256-PHqjruFOcsGT3rdFS/GD3wEvalCmoRY4BtIKFxCjKDw=";
-      stripLen = 1;
-    })
-  ];
-
   nativeBuildInputs = [ cmake ];
 
   cmakeFlags = [

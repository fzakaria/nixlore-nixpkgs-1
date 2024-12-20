From: "Quinn Edenfield" <125415641+quinneden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] Apply suggestions from code review
Date: Fri, 20 Dec 2024 23:13:08 +0000
Message-ID: <366956.patch.8d5a130f23be@nixpkgs.nixlore.dev>
In-Reply-To: <366956@nixpkgs.nixlore.dev>
References: <366956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366956/commits/8d5a130f23be4422544ab02438446649cd7c656e
X-GitHub-Login: quinneden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Yueh-Shun Li <shamrocklee@posteo.net>
---
 pkgs/by-name/th/thorium/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/th/thorium/package.nix b/pkgs/by-name/th/thorium/package.nix
index eedcd01d45dc..568879d1416b 100644
--- a/pkgs/by-name/th/thorium/package.nix
+++ b/pkgs/by-name/th/thorium/package.nix
@@ -4,7 +4,7 @@
   undmg,
   lib,
 }:
-stdenv.mkDerivation (finalAttrs: rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "thorium";
   version = "126.0.6478.231";
 
@@ -17,7 +17,7 @@ stdenv.mkDerivation (finalAttrs: rec {
 
   unpackPhase = ''
     runHook preUnpack
-    undmg ${src}
+    undmg "$src"
     rm ./Applications
     runHook postUnpack
   '';

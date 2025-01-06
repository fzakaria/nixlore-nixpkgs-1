From: "Sergei Zimmerman" <145775305+xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] manaplus: build without internalsdlgfx
Date: Mon, 06 Jan 2025 18:25:38 +0000
Message-ID: <371516.patch.e05eeab01dd3@nixpkgs.nixlore.dev>
In-Reply-To: <371516@nixpkgs.nixlore.dev>
References: <371516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371516/commits/e05eeab01dd3d24004396c8587afc54f984d95d3
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 67b4a819d2d2fa0cd4d6bd975e40141ca0594900)
---
 pkgs/games/manaplus/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/games/manaplus/default.nix b/pkgs/games/manaplus/default.nix
index 6696826436c4..e9ce75c4b051 100644
--- a/pkgs/games/manaplus/default.nix
+++ b/pkgs/games/manaplus/default.nix
@@ -29,6 +29,8 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "sha256-OVmCqK8undrBKgY5bB2spezmYwWXnmrPlSpV5euortc=";
   };
 
+  # The unstable version has this commit that fixes missing <cstdint> include:
+  # https://gitlab.com/manaplus/manaplus/-/commit/63912a8a6bfaecdb6b40d2a89191a2fb5af32906
   patches = [
     # https://gitlab.com/manaplus/manaplus/-/issues/33
     ./0001-libxml2-const-ptr-and-missing-include.patch
@@ -60,8 +62,9 @@ stdenv.mkDerivation (finalAttrs: {
   strictDeps = true;
 
   configureFlags = [
-    "--with-sdl2"
-    "--without-dyecmd"
+    (lib.withFeature true "sdl2")
+    (lib.withFeature false "dyecmd")
+    (lib.withFeature false "internalsdlgfx")
   ];
 
   enableParallelBuilding = true;

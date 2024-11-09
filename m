From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] wipeout-rewrite: Add passthru.updateScript
Date: Sat, 09 Nov 2024 00:33:27 +0000
Message-ID: <354647.patch.9bca23b06b32@nixpkgs.nixlore.dev>
In-Reply-To: <354647@nixpkgs.nixlore.dev>
References: <354647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354647/commits/9bca23b06b3241cf10656cd338e02063d5f1be93
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/wipeout-rewrite/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/games/wipeout-rewrite/default.nix b/pkgs/games/wipeout-rewrite/default.nix
index e0ea54b3a6d0..a8244331d361 100644
--- a/pkgs/games/wipeout-rewrite/default.nix
+++ b/pkgs/games/wipeout-rewrite/default.nix
@@ -2,6 +2,7 @@
   stdenv,
   lib,
   fetchFromGitHub,
+  unstableGitUpdater,
   makeWrapper,
   Foundation,
   glew,
@@ -63,6 +64,8 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
+  passthru.updateScript = unstableGitUpdater { };
+
   meta = {
     mainProgram = "wipegame";
     description = "Re-implementation of the 1995 PSX game wipEout";

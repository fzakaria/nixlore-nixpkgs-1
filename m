From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] zchunk: rework
Date: Thu, 01 Aug 2024 02:59:20 +0000
Message-ID: <331432.patch.bb5c5eb3b021@nixpkgs.nixlore.dev>
In-Reply-To: <331432@nixpkgs.nixlore.dev>
References: <331432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331432/commits/bb5c5eb3b021e3fdadbdfb4ac4404593866ae886
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- man output
- strictDeps
- updater
- meta.mainProgram
---
 pkgs/by-name/zc/zchunk/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/zc/zchunk/package.nix b/pkgs/by-name/zc/zchunk/package.nix
index 0e9cfc9904be..a7718cebda58 100644
--- a/pkgs/by-name/zc/zchunk/package.nix
+++ b/pkgs/by-name/zc/zchunk/package.nix
@@ -3,6 +3,7 @@
   argp-standalone,
   curl,
   fetchFromGitHub,
+  gitUpdater,
   meson,
   ninja,
   pkg-config,
@@ -36,8 +37,14 @@ stdenv.mkDerivation (finalAttrs: {
     "out"
     "dev"
     "lib"
+    "man"
   ];
 
+  strictDeps = true;
+
+  passthru = {
+    updateScript = gitUpdater { };
+  };
 
   meta = {
     homepage = "https://github.com/zchunk/zchunk";
@@ -51,6 +58,7 @@ stdenv.mkDerivation (finalAttrs: {
       you downloaded is, in fact, the file you wanted.
     '';
     license = lib.licenses.bsd2;
+    mainProgram = "zck";
     maintainers = with lib.maintainers; [ AndersonTorres ];
     platforms = lib.platforms.unix;
   };

From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] crossfire-client: fix build
Date: Tue, 18 Mar 2025 15:34:33 +0000
Message-ID: <390992.patch.0ebdcc7447e8@nixpkgs.nixlore.dev>
In-Reply-To: <390992@nixpkgs.nixlore.dev>
References: <390992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390992/commits/0ebdcc7447e84c0fbdfd973f3d0d1a2e706ae5d7
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

commit 7aeac03 (PR #386495) dropped libX11 and libGLU from propagatedBuildInputs in SDL_compat, and #389106 pointed SDL to SDL_compat, which broke this build

Hydra fail: https://hydra.nixos.org/build/292730126
---
 pkgs/games/crossfire/crossfire-client.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/games/crossfire/crossfire-client.nix b/pkgs/games/crossfire/crossfire-client.nix
index 2f96c2bf4cc4..2d3401914109 100644
--- a/pkgs/games/crossfire/crossfire-client.nix
+++ b/pkgs/games/crossfire/crossfire-client.nix
@@ -9,6 +9,8 @@
   gtk2,
   pcre,
   zlib,
+  libGL,
+  libGLU,
   libpng,
   fribidi,
   harfbuzzFull,
@@ -45,6 +47,8 @@ stdenv.mkDerivation {
     gtk2
     pcre
     zlib
+    libGL
+    libGLU
     libpng
     fribidi
     harfbuzzFull

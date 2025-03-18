From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zaz: fix build
Date: Tue, 18 Mar 2025 10:32:28 +0000
Message-ID: <390919.patch.8f57521d5bf0@nixpkgs.nixlore.dev>
In-Reply-To: <390919@nixpkgs.nixlore.dev>
References: <390919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390919/commits/8f57521d5bf0a68595d78319cf6ca276759c04d4
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

commit 7aeac03 (PR #386495) dropped libX11 and libGLU from propagatedBuildInputs in SDL_compat, and #389106 pointed SDL to SDL_compat, which broke this build

Hydra failure: https://hydra.nixos.org/build/292774821
---
 pkgs/by-name/za/zaz/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/za/zaz/package.nix b/pkgs/by-name/za/zaz/package.nix
index 166048c8689d..43047af5895f 100644
--- a/pkgs/by-name/za/zaz/package.nix
+++ b/pkgs/by-name/za/zaz/package.nix
@@ -6,6 +6,7 @@
   SDL,
   SDL_image,
   libgbm,
+  libGL,
   libtheora,
   libvorbis,
   libogg,
@@ -29,6 +30,7 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.getDev SDL)
     SDL_image
     libgbm
+    libGL
     libtheora
     libvorbis.dev
     libogg

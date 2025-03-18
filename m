From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] btanks: fix build
Date: Tue, 18 Mar 2025 15:10:08 +0000
Message-ID: <390986.patch.57988f96f422@nixpkgs.nixlore.dev>
In-Reply-To: <390986@nixpkgs.nixlore.dev>
References: <390986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390986/commits/57988f96f422fbcc58b26e77e32d2b20a823ce09
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

commit 7aeac03 (PR #386495) dropped libX11 and libGLU from propagatedBuildInputs in SDL_compat, and #389106 pointed SDL to SDL_compat, which broke this build

Hydra fail: https://hydra.nixos.org/build/292729441
---
 pkgs/by-name/bt/btanks/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/bt/btanks/package.nix b/pkgs/by-name/bt/btanks/package.nix
index 95c58f9ef018..795733f2a24b 100644
--- a/pkgs/by-name/bt/btanks/package.nix
+++ b/pkgs/by-name/bt/btanks/package.nix
@@ -6,7 +6,9 @@
   fetchpatch,
   fetchurl,
   libGL,
+  libGLU,
   libvorbis,
+  libX11,
   lua,
   pkg-config,
   scons,
@@ -62,6 +64,8 @@ stdenv.mkDerivation (finalAttrs: {
     SDL_image
     expat
     libGL
+    libGLU
+    libX11
     libvorbis
     lua
     smpeg

From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jack_oscrolloscope: fix build
Date: Tue, 18 Mar 2025 19:53:17 +0000
Message-ID: <391059.patch.04df50e860f6@nixpkgs.nixlore.dev>
In-Reply-To: <391059@nixpkgs.nixlore.dev>
References: <391059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391059/commits/04df50e860f6dbdfa92cb7871bd6eb840cec888f
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

commit 7aeac03 (PR #386495) dropped libX11 and libGLU from propagatedBuildInputs in SDL_compat, and #389106 pointed SDL to SDL_compat, which broke this build

Hydra fail: https://hydra.nixos.org/build/292734958
---
 pkgs/by-name/ja/jack_oscrolloscope/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ja/jack_oscrolloscope/package.nix b/pkgs/by-name/ja/jack_oscrolloscope/package.nix
index 82b8da7773a9..61f696842218 100644
--- a/pkgs/by-name/ja/jack_oscrolloscope/package.nix
+++ b/pkgs/by-name/ja/jack_oscrolloscope/package.nix
@@ -6,6 +6,7 @@
   libjack2,
   libGLU,
   libGL,
+  libX11,
   pkg-config,
 }:
 
@@ -24,6 +25,7 @@ stdenv.mkDerivation rec {
     libjack2
     libGLU
     libGL
+    libX11
   ];
 
   installPhase = ''

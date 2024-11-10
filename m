From: =?utf-8?q?Oliv=C3=A9r_Falvai?= <ofalvai@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netsurf.browser: fix darwin builds
Date: Sun, 10 Nov 2024 18:51:00 +0000
Message-ID: <355038.patch.62d3c4fb592b@nixpkgs.nixlore.dev>
In-Reply-To: <355038@nixpkgs.nixlore.dev>
References: <355038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355038/commits/62d3c4fb592bf4c07db38a1183dcefa6fd273213
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://hydra.nixos.org/build/276866240
---
 pkgs/applications/networking/browsers/netsurf/browser.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/networking/browsers/netsurf/browser.nix b/pkgs/applications/networking/browsers/netsurf/browser.nix
index 2397145a21c4..760bd691dfb8 100644
--- a/pkgs/applications/networking/browsers/netsurf/browser.nix
+++ b/pkgs/applications/networking/browsers/netsurf/browser.nix
@@ -109,6 +109,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   env.CFLAGS = lib.optionalString stdenv.hostPlatform.isDarwin "-D_DARWIN_C_SOURCE";
 
+  env.NIX_LDFLAGS = lib.optionalString stdenv.hostPlatform.isDarwin "-liconv";
+
   patchPhase = lib.optionalString stdenv.cc.isClang ''
     runHook prePatch
 

From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] caprice32: fix build
Date: Tue, 18 Mar 2025 14:21:57 +0000
Message-ID: <390972.patch.8b2f1319b4a9@nixpkgs.nixlore.dev>
In-Reply-To: <390972@nixpkgs.nixlore.dev>
References: <390972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390972/commits/8b2f1319b4a9911eacb264c67103f8bd08084f44
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

commit 7aeac03 (PR #386495) dropped libX11 and libGLU from propagatedBuildInputs in SDL_compat, and #389106 pointed SDL to SDL_compat, which broke this build

Hydra fail: https://hydra.nixos.org/build/292729609
---
 pkgs/by-name/ca/caprice32/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ca/caprice32/package.nix b/pkgs/by-name/ca/caprice32/package.nix
index a5dde1c577e3..0b173cbe4af3 100644
--- a/pkgs/by-name/ca/caprice32/package.nix
+++ b/pkgs/by-name/ca/caprice32/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   desktop-file-utils,
+  libGLU,
   libpng,
   pkg-config,
   SDL,
@@ -30,6 +31,7 @@ stdenv.mkDerivation rec {
     pkg-config
   ];
   buildInputs = [
+    libGLU
     libpng
     SDL
     freetype

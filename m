From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] _1oom: fix build
Date: Tue, 18 Mar 2025 13:09:17 +0000
Message-ID: <390959.patch.c028a886f17c@nixpkgs.nixlore.dev>
In-Reply-To: <390959@nixpkgs.nixlore.dev>
References: <390959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390959/commits/c028a886f17c4f258784f30967d366bb6ec475a9
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

commit 7aeac03 (PR #386495) dropped libX11 and libGLU from propagatedBuildInputs in SDL_compat, and #389106 pointed SDL to SDL_compat, which broke this build

Hydra fail: https://hydra.nixos.org/build/292728420
---
 pkgs/by-name/_1/_1oom/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/_1/_1oom/package.nix b/pkgs/by-name/_1/_1oom/package.nix
index ab64c0b300f9..2dfd5476c152 100644
--- a/pkgs/by-name/_1/_1oom/package.nix
+++ b/pkgs/by-name/_1/_1oom/package.nix
@@ -6,6 +6,7 @@
   autoreconfHook,
   allegro,
   libsamplerate,
+  libGLU,
   libX11,
   libXext,
   SDL,
@@ -30,6 +31,7 @@ stdenv.mkDerivation rec {
   buildInputs = [
     allegro
     libsamplerate
+    libGLU
     libX11
     libXext
     SDL

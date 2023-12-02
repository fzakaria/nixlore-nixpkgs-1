From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sagittarius-scheme: mark broken on aarch64-darwin
Date: Sat, 02 Dec 2023 02:11:20 +0000
Message-ID: <271572.patch.3d64ace51e7a@nixpkgs.nixlore.dev>
In-Reply-To: <271572@nixpkgs.nixlore.dev>
References: <271572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271572/commits/3d64ace51e7a60067c0b5242697d0f213063e22d
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sagittarius Scheme doesn't support aarch64-darwin yet.

(cherry picked from commit 87b356872620ec18f3ce22bd1a03dc1ea13d1da2)
---
 pkgs/development/compilers/sagittarius-scheme/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/compilers/sagittarius-scheme/default.nix b/pkgs/development/compilers/sagittarius-scheme/default.nix
index 255540c08fe8..941ac1bcb2c3 100644
--- a/pkgs/development/compilers/sagittarius-scheme/default.nix
+++ b/pkgs/development/compilers/sagittarius-scheme/default.nix
@@ -34,6 +34,7 @@ stdenv.mkDerivation rec {
   env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.isDarwin "-Wno-error=int-conversion";
 
   meta = with lib; {
+    broken = stdenv.isDarwin && stdenv.isAarch64;
     description = "An R6RS/R7RS Scheme system";
     longDescription = ''
       Sagittarius Scheme is a free Scheme implementation supporting

From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sagittarius-scheme: mark broken on aarch64-darwin
Date: Fri, 01 Dec 2023 04:38:36 +0000
Message-ID: <271361.patch.87b356872620@nixpkgs.nixlore.dev>
In-Reply-To: <271361@nixpkgs.nixlore.dev>
References: <271361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271361/commits/87b356872620ec18f3ce22bd1a03dc1ea13d1da2
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sagittarius Scheme doesn't support aarch64-darwin yet.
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

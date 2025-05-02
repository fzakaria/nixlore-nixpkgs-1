From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pokerth: unbreak by pinning boost
Date: Fri, 02 May 2025 23:15:07 +0000
Message-ID: <403779.patch.27b7653bc65c@nixpkgs.nixlore.dev>
In-Reply-To: <403779@nixpkgs.nixlore.dev>
References: <403779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403779/commits/27b7653bc65ce3f66a05fff698334a65bca47aee
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes https://hydra.nixos.org/build/295030184
fixes https://hydra.nixos.org/build/295030187
---
 pkgs/games/pokerth/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/games/pokerth/default.nix b/pkgs/games/pokerth/default.nix
index f8ef4e598d0f..1f3e43e02d1f 100644
--- a/pkgs/games/pokerth/default.nix
+++ b/pkgs/games/pokerth/default.nix
@@ -7,7 +7,7 @@
   qtbase,
   SDL,
   SDL_mixer,
-  boost,
+  boost181,
   curl,
   gsasl,
   libgcrypt,
@@ -19,6 +19,10 @@
   target ? "client",
 }:
 
+let
+  boost = boost181;
+in
+
 mkDerivation rec {
   pname = "pokerth-${target}";
   version = "1.1.2";

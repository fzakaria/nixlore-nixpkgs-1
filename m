From: "Robin Appelman" <robin@icewind.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openloco: add xorg.libX11 to build input
Date: Sat, 19 Apr 2025 18:40:48 +0000
Message-ID: <400145.patch.5f70f8658b09@nixpkgs.nixlore.dev>
In-Reply-To: <400145@nixpkgs.nixlore.dev>
References: <400145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400145/commits/5f70f8658b09503270fc6d0ef68f59f0cfcede41
X-GitHub-Login: icewind1991
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #399794
---
 pkgs/games/openloco/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/games/openloco/default.nix b/pkgs/games/openloco/default.nix
index 09febb495f3f..5741e8d2c2aa 100644
--- a/pkgs/games/openloco/default.nix
+++ b/pkgs/games/openloco/default.nix
@@ -11,6 +11,7 @@
   pkg-config,
   yaml-cpp,
   fmt,
+  xorg,
 }:
 let
   sfl-src = fetchFromGitHub {
@@ -68,6 +69,7 @@ stdenv.mkDerivation rec {
     openal
     yaml-cpp
     fmt
+    xorg.libX11
   ];
 
   meta = {

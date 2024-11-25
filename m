From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/29] dotnet: use stdenvNoCC for runtime/sdk
Date: Mon, 25 Nov 2024 16:15:00 +0000
Message-ID: <359035.patch.7f19c8364295@nixpkgs.nixlore.dev>
In-Reply-To: <359035@nixpkgs.nixlore.dev>
References: <359035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359035/commits/7f19c836429569e8bfed171349264a6f7719c85c
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 6bed24773e134d7427a48cfdb856665f5f4b3c05)
---
 pkgs/development/compilers/dotnet/common.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/dotnet/common.nix b/pkgs/development/compilers/dotnet/common.nix
index 426eb848d869..afe12279fd72 100644
--- a/pkgs/development/compilers/dotnet/common.nix
+++ b/pkgs/development/compilers/dotnet/common.nix
@@ -1,4 +1,3 @@
-# TODO: switch to stdenvNoCC
 {
   stdenv,
   stdenvNoCC,
@@ -21,7 +20,7 @@
   xmlstarlet,
 }:
 type: args:
-stdenv.mkDerivation (
+stdenvNoCC.mkDerivation (
   finalAttrs:
   args
   // {

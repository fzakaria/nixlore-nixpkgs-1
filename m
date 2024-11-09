From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] darwin.openwith: remove apple_sdk.frameworks
Date: Sat, 09 Nov 2024 13:25:07 +0000
Message-ID: <354766.patch.a50d7295727e@nixpkgs.nixlore.dev>
In-Reply-To: <354766@nixpkgs.nixlore.dev>
References: <354766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354766/commits/a50d7295727eff61665857da55d6d5e04c2aa540
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the apple sdk is now propagated by swift
---
 pkgs/os-specific/darwin/openwith/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/os-specific/darwin/openwith/default.nix b/pkgs/os-specific/darwin/openwith/default.nix
index dbbd94fe4363..3631f7d495be 100644
--- a/pkgs/os-specific/darwin/openwith/default.nix
+++ b/pkgs/os-specific/darwin/openwith/default.nix
@@ -1,7 +1,7 @@
 { lib, swiftPackages, fetchFromGitHub }:
 
 let
-  inherit (swiftPackages) apple_sdk stdenv swift;
+  inherit (swiftPackages) stdenv swift;
   arch = if stdenv.hostPlatform.isAarch64 then "arm64" else "x86_64";
 in
 stdenv.mkDerivation rec {
@@ -17,8 +17,6 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ swift ];
 
-  buildInputs = with apple_sdk.frameworks; [ AppKit Foundation UniformTypeIdentifiers ];
-
   makeFlags = [ "openwith_${arch}" ];
 
   installPhase = ''

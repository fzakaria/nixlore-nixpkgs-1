From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 036/100] darwin.openwith: remove apple_sdk.frameworks
Date: Thu, 03 Oct 2024 01:21:10 +0000
Message-ID: <346040.patch.21292fb4814e@nixpkgs.nixlore.dev>
In-Reply-To: <346040@nixpkgs.nixlore.dev>
References: <346040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346040/commits/21292fb4814e4256feedb3c3643c84d8cd871b81
X-GitHub-Login: vandrw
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

From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] uiua: remove legacy darwin deps
Date: Sat, 07 Dec 2024 22:12:36 +0000
Message-ID: <362951.patch.8c3258c18031@nixpkgs.nixlore.dev>
In-Reply-To: <362951@nixpkgs.nixlore.dev>
References: <362951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362951/commits/8c3258c180319ee96341e17fc08ef966686abe1c
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ui/uiua/package.nix | 12 +-----------
 1 file changed, 1 insertion(+), 11 deletions(-)

diff --git a/pkgs/by-name/ui/uiua/package.nix b/pkgs/by-name/ui/uiua/package.nix
index 9c3de766bcff..95ab379820f3 100644
--- a/pkgs/by-name/ui/uiua/package.nix
+++ b/pkgs/by-name/ui/uiua/package.nix
@@ -5,7 +5,6 @@
   fetchFromGitHub,
   pkg-config,
 
-  darwin,
   audioSupport ? true,
   alsa-lib,
   webcamSupport ? false,
@@ -15,9 +14,6 @@
   uiua,
 }:
 
-let
-  inherit (darwin.apple_sdk.frameworks) AppKit AudioUnit CoreServices;
-in
 rustPlatform.buildRustPackage rec {
   pname = "uiua";
   version = "0.13.0";
@@ -35,13 +31,7 @@ rustPlatform.buildRustPackage rec {
     lib.optionals (webcamSupport || stdenv.hostPlatform.isDarwin) [ rustPlatform.bindgenHook ]
     ++ lib.optionals audioSupport [ pkg-config ];
 
-  buildInputs =
-    lib.optionals stdenv.hostPlatform.isDarwin [
-      AppKit
-      CoreServices
-    ]
-    ++ lib.optionals (audioSupport && stdenv.hostPlatform.isDarwin) [ AudioUnit ]
-    ++ lib.optionals (audioSupport && stdenv.hostPlatform.isLinux) [ alsa-lib ];
+  buildInputs = lib.optionals (audioSupport && stdenv.hostPlatform.isLinux) [ alsa-lib ];
 
   buildFeatures = lib.optional audioSupport "audio" ++ lib.optional webcamSupport "webcam";
 

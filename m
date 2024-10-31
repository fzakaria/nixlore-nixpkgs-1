From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] kando: use apple-sdk_11
Date: Thu, 31 Oct 2024 19:36:29 +0000
Message-ID: <352699.patch.2296b4783254@nixpkgs.nixlore.dev>
In-Reply-To: <352699@nixpkgs.nixlore.dev>
References: <352699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352699/commits/2296b47832546627d65012a5a5a8db479b37137e
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/kando/package.nix | 14 +++++---------
 1 file changed, 5 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/ka/kando/package.nix b/pkgs/by-name/ka/kando/package.nix
index 5456a4bd8b46..96eb5638661c 100644
--- a/pkgs/by-name/ka/kando/package.nix
+++ b/pkgs/by-name/ka/kando/package.nix
@@ -3,7 +3,6 @@
   stdenv,
   buildNpmPackage,
   fetchFromGitHub,
-  overrideSDK,
 
   electron,
   nodejs,
@@ -20,15 +19,10 @@
   libXtst,
   libXi,
   wayland,
-  darwin,
+  apple-sdk_11,
 }:
 
-let
-  buildNpmPackage' = buildNpmPackage.override {
-    stdenv = if stdenv.isDarwin then overrideSDK stdenv "11.0" else stdenv;
-  };
-in
-buildNpmPackage' rec {
+buildNpmPackage rec {
   pname = "kando";
   version = "1.4.0";
 
@@ -64,7 +58,9 @@ buildNpmPackage' rec {
       libXi
       wayland
     ]
-    ++ lib.optionals stdenv.isDarwin [ darwin.apple_sdk_11_0.frameworks.AppKit ];
+    ++ lib.optionals stdenv.isDarwin [
+      apple-sdk_11
+    ];
 
   dontUseCmakeConfigure = true;
 

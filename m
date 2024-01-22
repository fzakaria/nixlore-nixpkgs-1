From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jellyfin: move pins of dotnet-runtime and dotnet-sdk to top-level
Date: Mon, 22 Jan 2024 23:55:20 +0000
Message-ID: <283034.patch.5246d57f5f7c@nixpkgs.nixlore.dev>
In-Reply-To: <283034@nixpkgs.nixlore.dev>
References: <283034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283034/commits/5246d57f5f7c6e3af66987a3843265a1f73bc30d
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Alphabetically order parameters.
---
 pkgs/servers/jellyfin/default.nix | 14 +++++++-------
 pkgs/top-level/all-packages.nix   |  2 ++
 2 files changed, 9 insertions(+), 7 deletions(-)

diff --git a/pkgs/servers/jellyfin/default.nix b/pkgs/servers/jellyfin/default.nix
index b627ef4d0325..0d7c06e6fcb2 100644
--- a/pkgs/servers/jellyfin/default.nix
+++ b/pkgs/servers/jellyfin/default.nix
@@ -1,15 +1,16 @@
-{ lib
+{ buildDotnetModule
+, dotnet-runtime
+, dotnet-sdk
 , fetchFromGitHub
 , fetchurl
-, nixosTests
-, stdenv
-, dotnetCorePackages
-, buildDotnetModule
 , ffmpeg
 , fontconfig
 , freetype
 , jellyfin-web
+, lib
+, nixosTests
 , sqlite
+, stdenv
 }:
 
 buildDotnetModule rec {
@@ -40,8 +41,7 @@ buildDotnetModule rec {
     fontconfig
     freetype
   ];
-  dotnet-sdk = dotnetCorePackages.sdk_6_0;
-  dotnet-runtime = dotnetCorePackages.aspnetcore_6_0;
+
   dotnetBuildFlags = [ "--no-self-contained" ];
 
   preInstall = ''
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f4315781776c..fa27fccb8128 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5753,6 +5753,8 @@ with pkgs;
   jellycli = callPackage ../applications/audio/jellycli { };
 
   jellyfin = callPackage ../servers/jellyfin {
+    dotnet-runtime = dotnetCorePackages.aspnetcore_6_0;
+    dotnet-sdk = dotnetCorePackages.sdk_6_0;
     ffmpeg = jellyfin-ffmpeg;
   };
 

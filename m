From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] scarab: remove nuget patch
Date: Thu, 05 Dec 2024 14:05:44 +0000
Message-ID: <362089.patch.ca435f752dcd@nixpkgs.nixlore.dev>
In-Reply-To: <362089@nixpkgs.nixlore.dev>
References: <362089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362089/commits/ca435f752dcd33d6add5bf1fb22eff493afcd47d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 7cd9f932236ead6a8af90c3618406845b3111a56)
---
 pkgs/by-name/sc/scarab/package.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/pkgs/by-name/sc/scarab/package.nix b/pkgs/by-name/sc/scarab/package.nix
index c43435e8973a..7a68681a7f4f 100644
--- a/pkgs/by-name/sc/scarab/package.nix
+++ b/pkgs/by-name/sc/scarab/package.nix
@@ -31,12 +31,6 @@ buildDotnetModule rec {
       --replace-fail 'net6.0' 'net8.0'
   '';
 
-  preConfigureNuGet = ''
-    # This should really be in the upstream nuget.config
-    dotnet nuget add source https://api.nuget.org/v3/index.json \
-      -n nuget.org --configfile NuGet.Config
-  '';
-
   runtimeDeps = [
     bc
   ];

From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] scarab: remove nuget patch
Date: Mon, 02 Dec 2024 23:28:33 +0000
Message-ID: <361251.patch.7cd9f932236e@nixpkgs.nixlore.dev>
In-Reply-To: <361251@nixpkgs.nixlore.dev>
References: <361251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361251/commits/7cd9f932236ead6a8af90c3618406845b3111a56
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/scarab/package.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/pkgs/by-name/sc/scarab/package.nix b/pkgs/by-name/sc/scarab/package.nix
index 482a7d5a1160..a1484d8a23d4 100644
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

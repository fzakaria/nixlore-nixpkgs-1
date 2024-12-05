From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Revert "scarab: remove nuget patch"
Date: Thu, 05 Dec 2024 20:15:17 +0000
Message-ID: <362190.patch.b7e3f1fa54d9@nixpkgs.nixlore.dev>
In-Reply-To: <362190@nixpkgs.nixlore.dev>
References: <362190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362190/commits/b7e3f1fa54d9291b7484650062d9b109c8d71f31
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 7cd9f932236ead6a8af90c3618406845b3111a56.

(cherry picked from commit 8fb55a6eb93c8cac75ca31d68c075e0bdf63ef33)
---
 pkgs/by-name/sc/scarab/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/sc/scarab/package.nix b/pkgs/by-name/sc/scarab/package.nix
index dac80b14f84f..ea0ca5ca0ad3 100644
--- a/pkgs/by-name/sc/scarab/package.nix
+++ b/pkgs/by-name/sc/scarab/package.nix
@@ -31,6 +31,12 @@ buildDotnetModule rec {
       --replace-fail 'net6.0' 'net8.0'
   '';
 
+  preConfigureNuGet = ''
+    # This should really be in the upstream nuget.config
+    dotnet nuget add source https://api.nuget.org/v3/index.json \
+      -n nuget.org --configfile NuGet.Config
+  '';
+
   runtimeDeps = [
     bc
   ];

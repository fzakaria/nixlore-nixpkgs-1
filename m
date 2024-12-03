From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Revert "scarab: remove nuget patch"
Date: Tue, 03 Dec 2024 22:42:33 +0000
Message-ID: <361579.patch.8fb55a6eb93c@nixpkgs.nixlore.dev>
In-Reply-To: <361579@nixpkgs.nixlore.dev>
References: <361579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361579/commits/8fb55a6eb93c8cac75ca31d68c075e0bdf63ef33
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 7cd9f932236ead6a8af90c3618406845b3111a56.
---
 pkgs/by-name/sc/scarab/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/sc/scarab/package.nix b/pkgs/by-name/sc/scarab/package.nix
index ad4580990e49..5f829b4a2805 100644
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

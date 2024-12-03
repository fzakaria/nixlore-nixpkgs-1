From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] dotnet-outdated: format with nixfmt
Date: Tue, 03 Dec 2024 21:27:50 +0000
Message-ID: <361563.patch.95d7a5af4dfd@nixpkgs.nixlore.dev>
In-Reply-To: <361563@nixpkgs.nixlore.dev>
References: <361563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361563/commits/95d7a5af4dfdc9be97147638337e7af92885c1e6
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/dotnet-outdated/package.nix | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/do/dotnet-outdated/package.nix b/pkgs/by-name/do/dotnet-outdated/package.nix
index 2570178588bb..8979f8136609 100644
--- a/pkgs/by-name/do/dotnet-outdated/package.nix
+++ b/pkgs/by-name/do/dotnet-outdated/package.nix
@@ -1,7 +1,8 @@
-{ lib
-, fetchFromGitHub
-, buildDotnetModule
-, dotnetCorePackages
+{
+  lib,
+  fetchFromGitHub,
+  buildDotnetModule,
+  dotnetCorePackages,
 }:
 buildDotnetModule rec {
   pname = "dotnet-outdated";
@@ -24,7 +25,10 @@ buildDotnetModule rec {
   executables = "dotnet-outdated";
 
   dotnetFlags = [ "-p:TargetFrameworks=net8.0" ];
-  dotnetInstallFlags = [ "--framework" "net8.0" ];
+  dotnetInstallFlags = [
+    "--framework"
+    "net8.0"
+  ];
 
   meta = with lib; {
     description = ".NET Core global tool to display and update outdated NuGet packages in a project";

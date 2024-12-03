From: "Emilio Ziniades" <emilioz@za.velocitytrade.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dotnet-outdated: don't build for EOL sdks
Date: Tue, 03 Dec 2024 15:00:57 +0000
Message-ID: <361471.patch.a4473252ecd6@nixpkgs.nixlore.dev>
In-Reply-To: <361471@nixpkgs.nixlore.dev>
References: <361471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361471/commits/a4473252ecd60a1746d0ad6b483371e78946916f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e314747e0949e92697c2020f142145b9c59fe9e1)
---
 pkgs/by-name/do/dotnet-outdated/package.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/do/dotnet-outdated/package.nix b/pkgs/by-name/do/dotnet-outdated/package.nix
index dda5a0f75ffe..2570178588bb 100644
--- a/pkgs/by-name/do/dotnet-outdated/package.nix
+++ b/pkgs/by-name/do/dotnet-outdated/package.nix
@@ -3,10 +3,7 @@
 , buildDotnetModule
 , dotnetCorePackages
 }:
-let
-  dotnet-sdk = with dotnetCorePackages; combinePackages [ sdk_6_0 sdk_7_0 sdk_8_0 ];
-
-in buildDotnetModule rec {
+buildDotnetModule rec {
   pname = "dotnet-outdated";
   version = "4.6.4";
 
@@ -17,7 +14,7 @@ in buildDotnetModule rec {
     hash = "sha256-Ah5VOCIkSRkeDWk/KYHIc/OELo0T/HuJl0LEUiumlu0=";
   };
 
-  inherit dotnet-sdk;
+  dotnet-sdk = dotnetCorePackages.sdk_8_0;
   dotnet-runtime = dotnetCorePackages.runtime_8_0;
   useDotnetFromEnv = true;
 
@@ -26,6 +23,7 @@ in buildDotnetModule rec {
   projectFile = "src/DotNetOutdated/DotNetOutdated.csproj";
   executables = "dotnet-outdated";
 
+  dotnetFlags = [ "-p:TargetFrameworks=net8.0" ];
   dotnetInstallFlags = [ "--framework" "net8.0" ];
 
   meta = with lib; {

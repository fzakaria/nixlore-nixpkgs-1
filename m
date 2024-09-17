From: "BrainWart" <BrainWart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dotnet: add packages.lock.json support
Date: Tue, 17 Sep 2024 23:37:06 +0000
Message-ID: <342670.c2357204947@nixpkgs.nixlore.dev>
In-Reply-To: <342670@nixpkgs.nixlore.dev>
References: <342670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342670#issuecomment-2357204947
X-GitHub-Login: BrainWart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found the package `bicep`. I'm fixing bugs related to it building it now.

`nix build .#bicep`

```diff
 pkgs/by-name/bi/bicep/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/bi/bicep/package.nix b/pkgs/by-name/bi/bicep/package.nix
index d8246c545890..0aa96eafb39b 100644
--- a/pkgs/by-name/bi/bicep/package.nix
+++ b/pkgs/by-name/bi/bicep/package.nix
@@ -24,7 +24,8 @@ buildDotnetModule rec {

   projectFile = "src/Bicep.Cli/Bicep.Cli.csproj";

-  nugetDeps = ./deps.nix;
+  nugetDeps = "${src}/src/Bicep.Cli/packages.lock.json";
+  nugetDepsIsLockFile = true;

   dotnet-sdk = dotnetCorePackages.sdk_8_0;
```

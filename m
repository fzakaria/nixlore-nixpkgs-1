From: "emilioziniades" <emilioziniades@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet-outdated: don't build for EOL sdks
Date: Mon, 02 Dec 2024 12:35:15 +0000
Message-ID: <361048.rc1865773151@nixpkgs.nixlore.dev>
In-Reply-To: <361048.rc1865673222@nixpkgs.nixlore.dev>
References: <361048@nixpkgs.nixlore.dev> <361048.rc1865673222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361048#discussion_r1865773151
X-GitHub-Login: emilioziniades
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/dotnet-outdated/package.nix b/pkgs/by-name/do/dotnet-outdated/package.nix
> @@ -1,42 +1,21 @@
> [...]
>  }:
> -let
> -  dotnet-sdk = with dotnetCorePackages; combinePackages [ sdk_6_0 sdk_7_0 sdk_8_0 ];
> -
> -in buildDotnetModule rec {
> -  pname = "dotnet-outdated";
> +buildDotnetGlobalTool {
> +  pname = "dotnet-outdated-tool";

Yup agreed - I changed it because the nuget is called `dotnet-outdated-tool`, but `buildDotnetGlobalTool` has a `nugetName` param which I have used instead now.

From: "konradmalik" <konradmalik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] dotnet: august 2024 upgrades
Date: Fri, 23 Aug 2024 09:43:49 +0000
Message-ID: <335969.rc1728694073@nixpkgs.nixlore.dev>
In-Reply-To: <335969.rc1726715252@nixpkgs.nixlore.dev>
References: <335969@nixpkgs.nixlore.dev> <335969.rc1726715252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335969#discussion_r1728694073
X-GitHub-Login: konradmalik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/roslyn-ls/package.nix b/pkgs/by-name/ro/roslyn-ls/package.nix
> @@ -1,9 +1,9 @@
>  { lib, fetchFromGitHub, buildDotnetModule, dotnetCorePackages, stdenvNoCC, testers, roslyn-ls, jq }:
>  let
>    pname = "roslyn-ls";
> -  dotnet-sdk = dotnetCorePackages.sdk_9_0;
> +  dotnet-sdk = with dotnetCorePackages; combinePackages [ sdk_6_0 sdk_7_0 sdk_8_0 sdk_9_0 ];

We could also just leave it as @Smaug123 suggested. Not sure what it means for the deprecated dotnet 7 though.

Also an idea - we could try setting props such that [this branch will be used](https://github.com/dotnet/roslyn/blob/d176f9b5a7220cd95a6d5811ba1c49ac392a2fdc/eng/targets/TargetFrameworks.props#L53) 
which, if I understand correctly, will force using only NetCurrent and NetPrevious which is [set to net9.0 in arcade](https://github.com/dotnet/arcade/blob/c8b7f328217240087a32e5dc9877b616ed96b7d8/src/Microsoft.DotNet.Arcade.Sdk/tools/TargetFrameworkDefaults.props#L14) and net8.0 respectively.

All that being said - maybe I should do it in a separate PR aimed just at roslyn-ls.

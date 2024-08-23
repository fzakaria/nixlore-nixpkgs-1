From: "konradmalik" <konradmalik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] dotnet: august 2024 upgrades
Date: Fri, 23 Aug 2024 09:42:05 +0000
Message-ID: <335969.rc1728691856@nixpkgs.nixlore.dev>
In-Reply-To: <335969.rc1726715252@nixpkgs.nixlore.dev>
References: <335969@nixpkgs.nixlore.dev> <335969.rc1726715252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335969#discussion_r1728691856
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

I'm fine with that if it works. Do you want to include it here, or should I create a PR? could try KnownAppHost there as well.

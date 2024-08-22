From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] dotnet: august 2024 upgrades
Date: Thu, 22 Aug 2024 17:38:52 +0000
Message-ID: <335969.rc1727559476@nixpkgs.nixlore.dev>
In-Reply-To: <335969.rc1726715252@nixpkgs.nixlore.dev>
References: <335969@nixpkgs.nixlore.dev> <335969.rc1726715252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335969#discussion_r1727559476
X-GitHub-Login: corngood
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

roslyn-ls uses the runtime packages from dotnet 6, 7, 8, and 9.  Including 7 here removes the dependency on its packages.  Unfortunately 6 and 8 are still present using older versions (6.0.32 and 8.0.7).  

I _think_ this is because sdk 9 preview 7 has hardcoded references to 6.0.32, 7.0.20, and 8.0.7, but I haven't had a chance to go digging for that yet.

I'm not sure what the best solution to this is.

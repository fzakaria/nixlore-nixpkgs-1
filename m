From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] dotnet: infrastructure updates
Date: Wed, 04 Dec 2024 20:00:18 +0000
Message-ID: <361563.rc1870205960@nixpkgs.nixlore.dev>
In-Reply-To: <361563.patch.abd7695ad57b@nixpkgs.nixlore.dev>
References: <361563@nixpkgs.nixlore.dev> <361563.patch.abd7695ad57b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361563#discussion_r1870205960
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/space-station-14-launcher/space-station-14-launcher.nix b/pkgs/games/space-station-14-launcher/space-station-14-launcher.nix
> @@ -56,7 +56,12 @@ buildDotnetModule rec {
> [...]
>    # SDK 6.0 required for Robust.LoaderApi
> -  dotnet-sdk = with dotnetCorePackages; combinePackages [ sdk_8_0 sdk_6_0 ];
> +  dotnet-sdk =
> +    with dotnetCorePackages;
> +    sdk_8_0
> +    // {
> +      inherit (sdk_8_0) packages targetPackages;
> +    };

Is this really needed here? it's just combining 8.0 with 8.0.

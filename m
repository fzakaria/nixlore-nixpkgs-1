From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] dotnet: infrastructure updates
Date: Thu, 05 Dec 2024 20:19:10 +0000
Message-ID: <361563.rc1872017991@nixpkgs.nixlore.dev>
In-Reply-To: <361563.rc1870205960@nixpkgs.nixlore.dev>
References: <361563@nixpkgs.nixlore.dev> <361563.rc1870205960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361563#discussion_r1872017991
X-GitHub-Login: gepbird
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

(coming from https://github.com/NixOS/nixpkgs/issues/326335#issuecomment-2521197344) If I understand correctly, you mistakenly bumped the inner `sdk_6_0` to `sdk_8_0` and you didn't intend to fix the EOL warning?
However if you did intend to fix or work around the EOL warning, can you explain how it doesn't actually remove the older SDK from the package?

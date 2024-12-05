From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] dotnet: infrastructure updates
Date: Thu, 05 Dec 2024 13:00:57 +0000
Message-ID: <361563.rc1871347081@nixpkgs.nixlore.dev>
In-Reply-To: <361563.rc1870189599@nixpkgs.nixlore.dev>
References: <361563@nixpkgs.nixlore.dev> <361563.rc1870189599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361563#discussion_r1871347081
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fs/fsautocomplete/package.nix b/pkgs/by-name/fs/fsautocomplete/package.nix
> @@ -36,11 +36,10 @@ buildDotnetModule (finalAttrs: rec {
> [...]
> -      sdk_6_0
> -      sdk_7_0
> -      sdk_8_0
> -    ];
> +    sdk_8_0
> +    // {
> +      inherit (sdk_6_0) packages targetPackages;
> +    };

For net 6, it definitely is just sweeping it under the rug, but I still think it's better for things to only depend on the SDKs they use, instead of using `combinePackages` solely to pull in nuget packages.

I'd be happy to mark all net6/7 nuget packages as insecure, but that's a separate problem IMO.

From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lumafly: use dotnet sdk 9 as sdk 7 has been marked insecure
Date: Wed, 11 Dec 2024 16:19:27 +0000
Message-ID: <360640.rc1880501709@nixpkgs.nixlore.dev>
In-Reply-To: <360640.rc1880477319@nixpkgs.nixlore.dev>
References: <360640@nixpkgs.nixlore.dev> <360640.rc1880477319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360640#discussion_r1880501709
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/lumafly/package.nix b/pkgs/by-name/lu/lumafly/package.nix
> @@ -17,18 +18,34 @@ buildDotnetModule rec {
> [...]
>      repo = "lumafly";
> -    rev = "v${version}";
> +    rev = "refs/tags/v${version}";
>      hash = "sha256-GVPMAwxbq9XlKjMKd9G5yUol42f+6lSyHukN7NMCVDA=";
>    };
>  
> +  # Use .NET 9.0 since 7.0 is EOL
> +  postPatch = ''

Yep, that works for this package

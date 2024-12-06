From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] dotnet: infrastructure updates
Date: Fri, 06 Dec 2024 12:56:26 +0000
Message-ID: <361563.rc1873294355@nixpkgs.nixlore.dev>
In-Reply-To: <361563.rc1870189599@nixpkgs.nixlore.dev>
References: <361563@nixpkgs.nixlore.dev> <361563.rc1870189599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361563#discussion_r1873294355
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

> Sounds like too much work for something we plan to remove in the long term, but it would make the deprecation process easier perhaps. If it's easy enough we could do it to make it easier on us to deprecate them as well.

I actually don't think it would work anyway.  I know you need to add the wrapper packages to `permittedInsecurePackages`, so I assume you'd still have to add everything that's transiently insecure.

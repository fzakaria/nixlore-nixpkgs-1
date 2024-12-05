From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] dotnet: infrastructure updates
Date: Thu, 05 Dec 2024 19:44:05 +0000
Message-ID: <361563.rc1871983135@nixpkgs.nixlore.dev>
In-Reply-To: <361563.rc1870189599@nixpkgs.nixlore.dev>
References: <361563@nixpkgs.nixlore.dev> <361563.rc1870189599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361563#discussion_r1871983135
X-GitHub-Login: GGG-KILLER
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

> > Another question, shouldn't we keep the 8.0 packages here (and elsewhere where this is used)?
> 
> They just become unused dependencies, so I don't think so.  I'd like to get to the point where you only pull in the nuget packages that are actually needed to target the frameworks/runtimes you need to target, and using the features you need (e.g. optionally ILC).
> 
> >  It feels wasteful to create a whole combined SDK when we only need the packages and targeting packages from it.
> 
> It shouldn't have to actually evaluate it, since it's just pulling out the passthru packages.

Oh, okay, fair enough.

> > And if possible, I'd like to have the packages be marked as insecure before we start actually using them so this doesn't end up unmarking packages as insecure and people mistakenly think these are safe to use.
> 
> There are so many old nuget packages being used all over the place.  I'm not against doing this, but I'm not sure how far to take it.
> 
> Lockfiles are the worst :|

Initially we should mark the EOL SDK packages as insecure, that'd be enough for the .NET 6 and 7 EOL effort.

If anyone fetches a deprecated/obsolete package from nuget on their own I think that's a separate issue that should be addressed but not as urgently as the EOL effort.

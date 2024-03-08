From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] doc: actually document `lib.customisation.makeScope`
Date: Fri, 08 Mar 2024 13:39:14 +0000
Message-ID: <294194.rc1517729591@nixpkgs.nixlore.dev>
In-Reply-To: <294194.rc1517656516@nixpkgs.nixlore.dev>
References: <294194@nixpkgs.nixlore.dev> <294194.rc1517656516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294194#discussion_r1517729591
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/customisation.nix b/lib/customisation.nix
> @@ -306,18 +306,117 @@ rec {
> [...]
> -     `overrideScope'` function allows subsequent modification of the package
> -     set in a consistent way, i.e. all packages in the set will be
> -     called with the overridden packages. The package sets may be
> -     hierarchical: the packages in the set are called with the scope
> -     provided by `newScope` and the set provides a `newScope` attribute
> -     which can form the parent scope for later package sets.
> +  /**
> +    Make an attribute set (a "scope") from functions that take arguments from that same attribute set.

TBH I don't exactly know what it's even for, and it seems like it's just a convenience wrapper around `callPackageWith` to be able to extend those base attribute sets more easily. The only reason I'm documenting this is because I care about `callPackage`. `callPackageWith` is the actual workhorse that sets up the `override` attribute and deals with the mess from `mkDerivation`. And even that is not the full story, because somewhere in `stdenv` we define the cross-compilation splicing.

So before anyone writes something stupid, I'm in favor of just showing *what* it does, because I can barely imagine anyone using it for non-magical reasons or without knowing what exactly they're doing.

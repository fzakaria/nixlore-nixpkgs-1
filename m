From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] doc: actually document `lib.customisation.makeScope`
Date: Sat, 09 Mar 2024 12:06:56 +0000
Message-ID: <294194.rc1518563385@nixpkgs.nixlore.dev>
In-Reply-To: <294194.rc1518297880@nixpkgs.nixlore.dev>
References: <294194@nixpkgs.nixlore.dev> <294194.rc1518297880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294194#discussion_r1518563385
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/customisation.nix b/lib/customisation.nix
> @@ -306,18 +306,117 @@ rec {
> [...]
> -     which can form the parent scope for later package sets.
> +  /**
> +    Make an attribute set (a "scope") from functions that take arguments from that same attribute set.
>  
> -     Type:
> -       makeScope :: (AttrSet -> ((AttrSet -> a) | Path) -> AttrSet -> a) -> (AttrSet -> AttrSet) -> AttrSet
> +    :::{#ex-makeScope .example}
> +    # Create an interdependent package set based on the scope of `pkgs`

Vaguely, yes, technically: all the attributes from the thing returned by `makeScope somethingsomething pkgs` will be available in `self`, such as `callPackage`

I just needed something to write in that heading. Suggestions how to clarify it?

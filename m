From: "mattpolzin" <mattpolzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] idris2Packages.buildIdris: propagate idris libraries
Date: Thu, 07 Mar 2024 19:19:25 +0000
Message-ID: <293813.rc1516698983@nixpkgs.nixlore.dev>
In-Reply-To: <293813.rc1516680607@nixpkgs.nixlore.dev>
References: <293813@nixpkgs.nixlore.dev> <293813.rc1516680607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293813#discussion_r1516698983
X-GitHub-Login: mattpolzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/idris2/build-idris.nix b/pkgs/development/compilers/idris2/build-idris.nix
> @@ -18,11 +18,13 @@
>  , ... }@attrs:
>  
>  let
> +  propagate = libs: lib.unique (lib.concatMap (nextLib: [nextLib] ++ nextLib.propagatedIdrisLibraries) libs);

Can you tell me a bit more about the flexibility you’re picturing?

I wouldn’t be surprised if the answer was yes, but I’ll say why my gut says no. `propagatedIdrisLibraries` is set non-optionally based on the `idrisLibraries` property which is itself not optional (but could be set to an empty list). The only way I can see `propagatedIdrisLibraries` not being set is if the `passthru` was overridden to exclude it and I’m not sure what the benefit of doing that would be.

Put another way, wanting `propagatedIdrisLibraries` not to be set would mean wanting to change the way the derivation uses those packages but you can change the way it uses those packages without removing `propagatedIdrisLibraries` at which point `propagatedIdrisLibraries` will just be calculated based on `idrisLibraries` and not used but to no detriment that I can think of.

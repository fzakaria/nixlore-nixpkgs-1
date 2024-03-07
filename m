From: "mattpolzin" <mattpolzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] idris2Packages.buildIdris: propagate idris libraries
Date: Thu, 07 Mar 2024 19:23:46 +0000
Message-ID: <293813.rc1516705368@nixpkgs.nixlore.dev>
In-Reply-To: <293813.rc1516680607@nixpkgs.nixlore.dev>
References: <293813@nixpkgs.nixlore.dev> <293813.rc1516680607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293813#discussion_r1516705368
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

Oh, unless you’re thinking of derivations passed as `idrisPackages` that are not themselves products of the `buildIdris` function. I hadn’t considered that. `idrisPackages` is documented as taking products of `buildIdris`, but, on the other hand, it’s not difficult to make `propagatedIdrisPackages` optional if that’s the kind of thing you were predicting.

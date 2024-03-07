From: "wchresta" <wchresta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] idris2Packages.buildIdris: propagate idris libraries
Date: Thu, 07 Mar 2024 19:07:01 +0000
Message-ID: <293813.rc1516680607@nixpkgs.nixlore.dev>
In-Reply-To: <293813.patch.a0a731443325@nixpkgs.nixlore.dev>
References: <293813@nixpkgs.nixlore.dev> <293813.patch.a0a731443325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293813#discussion_r1516680607
X-GitHub-Login: wchresta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/idris2/build-idris.nix b/pkgs/development/compilers/idris2/build-idris.nix
> @@ -18,11 +18,13 @@
>  , ... }@attrs:
>  
>  let
> +  propagate = libs: lib.unique (lib.concatMap (nextLib: [nextLib] ++ nextLib.propagatedIdrisLibraries) libs);

Should propagatedIdrisLibraries be optional? Would that make certain custom use cases a little easier, maybe?

From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.systems: deprecate `==` comparison between elaborated platforms
Date: Fri, 07 Feb 2025 20:59:24 +0000
Message-ID: <380005.rc1947186267@nixpkgs.nixlore.dev>
In-Reply-To: <380005.rc1947118877@nixpkgs.nixlore.dev>
References: <380005@nixpkgs.nixlore.dev> <380005.rc1947118877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380005#discussion_r1947186267
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/default.nix b/lib/systems/default.nix
> @@ -55,6 +75,11 @@ let
>    */
>    flakeExposed = import ./flake-systems.nix { };
>  
> +  /**
> +    Whether `x` is an elaborated system/platform.
> +  */
> +  isElaborated = x: x._type or null == "platform";
> +

Sure. I think I still had in my head the nixpkgs module wanting to check whether inputs were already elaborated. But you're right, those kinda public-facing changes shouldn't be necessary with this approach.

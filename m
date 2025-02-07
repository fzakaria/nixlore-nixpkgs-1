From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.systems: deprecate `==` comparison between elaborated platforms
Date: Fri, 07 Feb 2025 20:01:34 +0000
Message-ID: <380005.rc1947118877@nixpkgs.nixlore.dev>
In-Reply-To: <380005.patch.4eca30db7da1@nixpkgs.nixlore.dev>
References: <380005@nixpkgs.nixlore.dev> <380005.patch.4eca30db7da1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380005#discussion_r1947118877
X-GitHub-Login: wolfgangwalther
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

I'd just inline this check inside `elaborate`. I don't think we need to expose the `isElaborated` function, as mentioned in the other comment we should probably make this thing entirely internal only.

The beauty of this approach is, that we should not need to change any consumers. Nobody should need to know whether they're passing elaborated systems or not - it should just work.

From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.systems: deprecate `==` comparison between elaborated platforms
Date: Fri, 07 Feb 2025 19:57:11 +0000
Message-ID: <380005.rc1947114008@nixpkgs.nixlore.dev>
In-Reply-To: <380005.patch.4eca30db7da1@nixpkgs.nixlore.dev>
References: <380005@nixpkgs.nixlore.dev> <380005.patch.4eca30db7da1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380005#discussion_r1947114008
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/default.nix b/lib/systems/default.nix
> @@ -421,6 +449,11 @@ let
>            isNoStdTarget =
>              any (t: hasInfix t final.rust.rustcTarget) ["-none" "nvptx" "switch" "-uefi"];
>          };
> +      } // {
> +        _type = "platform";
> +        inherit input warnPlatformEquals;

If we're going with "`Platform.<function>` is OK", then we can also do something like `Platform.override { new stuff }` later on. This would take the original input and the new stuff and elaborate a new platform.

I don't see any other use for the original input than overriding.

In that case `input` would be purely internal, it doesn't really need to be exposed. We could either mark it as such, so e.g. `_input`.. or we could even just keep it in the `override` function's scope. That should already do it, right?

With that line of argument, maybe we remove the "preserve original input" commit from this PR and focus on getting rid of `==` comparison here? Then we can discuss the details of `.override` in a smaller PR.

From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.systems: deprecate `==` comparison between elaborated platforms
Date: Sat, 08 Feb 2025 12:25:30 +0000
Message-ID: <380005.rc1947718443@nixpkgs.nixlore.dev>
In-Reply-To: <380005.rc1947114008@nixpkgs.nixlore.dev>
References: <380005@nixpkgs.nixlore.dev> <380005.rc1947114008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380005#discussion_r1947718443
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

There is a very basic `override` for platforms in #380342 - this already seems to be enough.

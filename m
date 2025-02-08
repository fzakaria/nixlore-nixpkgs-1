From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pkgs/top-level: make package sets composable (platform override approach)
Date: Sat, 08 Feb 2025 13:32:15 +0000
Message-ID: <380342.rc1947816969@nixpkgs.nixlore.dev>
In-Reply-To: <380342.rc1947772692@nixpkgs.nixlore.dev>
References: <380342@nixpkgs.nixlore.dev> <380342.rc1947772692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380342#discussion_r1947816969
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/default.nix b/lib/systems/default.nix
> @@ -421,6 +421,11 @@ let
>            isNoStdTarget =
>              any (t: hasInfix t final.rust.rustcTarget) ["-none" "nvptx" "switch" "-uefi"];
>          };
> +      } // {
> +        _type = "platform";
> +        override = if allArgs._type or null == "platform" then allArgs.override else (
> +          newArgs: elaborate (allArgs // newArgs)

> 2. Allow more flexible usage (call `override` with either attrs or function)

I'm not sure whether we actually need (or want!) that flexibility. We currently have all the values we might be interested in available in `stdenv.hostPlatform` etc. - so an override via function would only allow us to see where those values are coming from, whether they were derived or original input.

It seems like we shouldn't need to make this distinction for practical use - at least all test cases pass without that, so that's quite encouraging.

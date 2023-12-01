From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/stub-ld: init module
Date: Fri, 01 Dec 2023 19:17:36 +0000
Message-ID: <269551.rc1412485905@nixpkgs.nixlore.dev>
In-Reply-To: <269551.rc1412396433@nixpkgs.nixlore.dev>
References: <269551@nixpkgs.nixlore.dev> <269551.rc1412396433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269551#discussion_r1412485905
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/default.nix b/lib/systems/default.nix
> @@ -89,6 +89,10 @@ rec {
>          # is why we use the more obscure "bfd" and not "binutils" for this
>          # choice.
>          else                                     "bfd";
> +      # The standard lib directory name on *other* implementations of this system, not nixpkgs'
> +      libDir = if final.isLinux && (final.isx86_64 || final.isMips64 || final.isPower64)
> +               then "lib64"
> +               else "lib";

Well, all the implementations I'm aware of use the same name under `/usr` for less system-critical libraries, as well. We happen to be using it relative to `/`, but it is valid to use it relative to deeper directories, and putting `/usr${libDir}` somewhere is going to look really weird compared to `/usr/${libDir}`.

Other potential uses include generalizing `buildFHSUserEnv` to other multiarch environments besides x86, where the `/usr` thing will matter, and everything will generally be put together in `$out` anyway.

Overall, I think it's just more ergonomic to not put the `/` on the front of the value.

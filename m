From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aliases: warnOnInstantiate all aliases if `config.warnAliases=true`
Date: Fri, 20 Jun 2025 06:03:07 +0000
Message-ID: <414658.rc2158117965@nixpkgs.nixlore.dev>
In-Reply-To: <414658.patch.3b5db57fc30a@nixpkgs.nixlore.dev>
References: <414658@nixpkgs.nixlore.dev> <414658.patch.3b5db57fc30a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414658#discussion_r2158117965
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -209,15 +207,62 @@ let
> [...]
> +      else
> +        # our lib.warnOnInstantiate override also removes __aliasWarningAttrName
> +        lib.warnOnInstantiate "'${name}' has been renamed to/replaced by '${alias.__aliasWarningAttrName}'"
> +          alias
> +    else
> +      name: alias: alias;
> +
> +  lib = lib'.extend (

use of extend was discouraged. cc @roberth. 
possibly extend lib without calling `extend`, 
I am a bit worried about this because after this PR:
`pkgs.lib` != `lib` 

A similar change was made in `flake.nix` and was highly regreted. We have to maintain that parallelism now and people are confused because about why `lib` is having different functions sometimes - depending how you import it.

Maybe bind `__aliasWarningAttrName = { warnAliases = true; }` ? That would also allow perPackage decisions which by default inherit true from the config of pkgs ?
(Just playing with ideas here)

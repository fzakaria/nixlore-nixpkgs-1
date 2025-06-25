From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aliases: warnOnInstantiate all aliases if `config.warnAliases=true`
Date: Wed, 25 Jun 2025 02:51:13 +0000
Message-ID: <414658.rc2165463030@nixpkgs.nixlore.dev>
In-Reply-To: <414658.rc2158117965@nixpkgs.nixlore.dev>
References: <414658@nixpkgs.nixlore.dev> <414658.rc2158117965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414658#discussion_r2165463030
X-GitHub-Login: pbsds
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

How about renaming `lib` to `_lib` in the file with a comment about how only using the "whitelisted" functions from a `inherit (_lib) ...;` in the let binding is allowed? Then we're free to make custom versions of some of the lib functions.

> Maybe bind `__aliasWarningAttrName = { warnAliases = true; }` ? That would also allow perPackage decisions which by default inherit true from the config of pkgs ?
> (Just playing with ideas here)

I don't quite understand what you mean by this nor what it achieves.

From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: remove deprecated functions and attributes
Date: Thu, 27 Jun 2024 00:02:46 +0000
Message-ID: <322755.rc1655660332@nixpkgs.nixlore.dev>
In-Reply-To: <322755.patch.a426ee8396fa@nixpkgs.nixlore.dev>
References: <322755@nixpkgs.nixlore.dev> <322755.patch.a426ee8396fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322755#discussion_r1655660332
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/deprecated/misc.nix b/lib/deprecated/misc.nix
> @@ -238,27 +238,6 @@ let
> [...]
> -  # merges attributes using //, if a name exists in both attributes
> -  # an error will be triggered unless its listed in mergeLists
> -  # so you can mergeAttrsNoOverride { buildInputs = [a]; } { buildInputs = [a]; } {} to get
> -  # { buildInputs = [a b]; }
> -  # merging buildPhase doesn't really make sense. The cases will be rare where appending /prefixing will fit your needs?
> -  # in these cases the first buildPhase will override the second one
> -  # ! deprecated, use mergeAttrByFunc instead
> -  mergeAttrsNoOverride = { mergeLists ? ["buildInputs" "propagatedBuildInputs"],

I think it would be most useful to do a `mapAttrs lib.warn` over all functions in this file, like the private module fields from before, with a link to an issue, then wait for a release to see if there's any justification for keeping any of them around.

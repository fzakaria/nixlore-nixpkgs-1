From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] lib/types: add `record` (simplified submodule)
Date: Tue, 08 Oct 2024 11:10:06 +0000
Message-ID: <334680.rc1791675603@nixpkgs.nixlore.dev>
In-Reply-To: <334680.patch.4432827b76e5@nixpkgs.nixlore.dev>
References: <334680@nixpkgs.nixlore.dev> <334680.patch.4432827b76e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334680#discussion_r1791675603
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types/record.nix b/lib/types/record.nix
> @@ -0,0 +1,124 @@
> [...]
> +          throw "In field ${lib.escapeNixIdentifier name} records do not support options with `apply`"
> +        else if value ? readOnly then
> +          throw "In field ${lib.escapeNixIdentifier name} records do not support options with `readOnly`"
> +        else
> +          value
> +      );
> +      fields' = checkFields fields;
> +      # TODO: should we also check optionalFields have no default?

Maybe I was wrong to use `mkOption`.
It means that we have these extra `checkFields` checks to cover known problems, but it also couples `record` and module, holding back both types.
It seems that all of the reuse we do get is from option _types_, not options themselves, or we wouldn't be peeling out `type` and `default` ourselves, below.
And we don't even want `default`s in the optional fields.
A `mkField` would be simpler, more efficient, and independent of modules. It seems that we only need `type` and `default`, but `internal`/`visible` and `meta` could be added.

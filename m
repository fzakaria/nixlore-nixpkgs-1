From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/dovecot: add settings option (RFC42)
Date: Mon, 02 Jun 2025 10:51:13 +0000
Message-ID: <410912.rc2120783789@nixpkgs.nixlore.dev>
In-Reply-To: <410912.rc2114335407@nixpkgs.nixlore.dev>
References: <410912@nixpkgs.nixlore.dev> <410912.rc2114335407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410912#discussion_r2120783789
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/dovecot.nix b/nixos/modules/services/mail/dovecot.nix
> @@ -272,22 +208,204 @@ let
> [...]
> +                    if builtins.match ''\[definition .*'' (last loc) != null then
> +                      sublist 0 (length loc - 1) loc
> +                    else
> +                      loc;
> +                in
> +                orig.merge loc' defs;
> +            in
> +            orig // { inherit merge; };

> > options._module.args.loc
> 
> Ohhh what, that does get passed to the submodule, but only like that?

The submodule [passes the prefix](https://github.com/NixOS/nixpkgs/blob/8a411150909570819828cff5d0501cd3c3500418/lib/types.nix#L1241) to its internal `lib.evalModules` call via the [`prefix` argument](https://github.com/NixOS/nixpkgs/blob/8a411150909570819828cff5d0501cd3c3500418/lib/modules.nix#L87).

IIRC `prefix` isn't made available to modules directly (I could be wrong on that), but it _is_ prefixed to all options' `loc`.

The `_modules.args` option is just an arbitrary option known to always exist, since it is declared by `evalModules` itself.

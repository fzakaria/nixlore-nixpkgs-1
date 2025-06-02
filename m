From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/dovecot: add settings option (RFC42)
Date: Mon, 02 Jun 2025 20:52:28 +0000
Message-ID: <410912.rc2122132231@nixpkgs.nixlore.dev>
In-Reply-To: <410912.rc2114335407@nixpkgs.nixlore.dev>
References: <410912@nixpkgs.nixlore.dev> <410912.rc2114335407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410912#discussion_r2122132231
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

`options._module.args.loc` is the location of the `_module.args` option. This _happens_ to include the location of the submodule as its prefix.

The location is `prefix ++ [ "_module" "args" ]`.

All option locations include the `prefix` passed to `evalModules`. There's nothing special about the `_module.args` option; I just chose it because all module evals have that option.

We could also use `options._module.specialArgs.loc`, `options._module.check.loc`, `options.section.type.loc`, `options.section.name.loc`, or the location of any other option in the submodule.

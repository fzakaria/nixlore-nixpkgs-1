From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/dovecot: add settings option (RFC42)
Date: Mon, 02 Jun 2025 13:53:00 +0000
Message-ID: <410912.rc2121225243@nixpkgs.nixlore.dev>
In-Reply-To: <410912.rc2114335407@nixpkgs.nixlore.dev>
References: <410912@nixpkgs.nixlore.dev> <410912.rc2114335407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410912#discussion_r2121225243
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

> (I see it's under `options` and not `config` somehow, is that it?)

Correct. You can access any attribute on `_module.arg`'s _`value`_ as a module arg.

An option's _value_ is available as `config.foo.bar` or `options.foo.bar.value`. The value is the result of merging all definitions using the option's type, and applying the option's `apply` function.

`loc` isn't part of the option's _value_, rather it is part of the option _itself_. I.e., the option's metadata.

The option metadata allows you to inspect things like `isDefined`, `highestPrio`, `definitions`, `type`, etc. You may find it interesting to inspect a configuration's `options` in the `nix repl` :grin:

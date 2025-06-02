From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/dovecot: add settings option (RFC42)
Date: Mon, 02 Jun 2025 12:52:36 +0000
Message-ID: <410912.rc2121069430@nixpkgs.nixlore.dev>
In-Reply-To: <410912.rc2114335407@nixpkgs.nixlore.dev>
References: <410912@nixpkgs.nixlore.dev> <410912.rc2114335407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410912#discussion_r2121069430
X-GitHub-Login: dblsaiko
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

Yeah, I think I saw that, and that's why I tried adding it as a module arg, i.e. `{config, loc, ...}: {…}`, because at least in top level NixOS modules everything under _module.args can be accessed like that. Is there something different about this one? (I see it's under options and not config somehow, is that it?)

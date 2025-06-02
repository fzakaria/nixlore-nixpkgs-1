From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/dovecot: add settings option (RFC42)
Date: Mon, 02 Jun 2025 20:47:41 +0000
Message-ID: <410912.rc2122125386@nixpkgs.nixlore.dev>
In-Reply-To: <410912.rc2114335407@nixpkgs.nixlore.dev>
References: <410912@nixpkgs.nixlore.dev> <410912.rc2114335407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410912#discussion_r2122125386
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

I'm not sure what you mean. There are no custom values here. `loc` is always available on all options.

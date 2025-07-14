From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/postsrd: settings option, hardening, postfix integration
Date: Mon, 14 Jul 2025 17:18:34 +0000
Message-ID: <424954.rc2205428930@nixpkgs.nixlore.dev>
In-Reply-To: <424954.patch.c915f104b0c8@nixpkgs.nixlore.dev>
References: <424954@nixpkgs.nixlore.dev> <424954.patch.c915f104b0c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424954#discussion_r2205428930
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/postsrsd.nix b/nixos/modules/services/mail/postsrsd.nix
> @@ -62,24 +87,125 @@ in
> [...]
> +              ];
> +              default = "=";
> +              description = ''
> +                Separator character in generated addresses
> +              '';
> +            };
> +
> +            srs-domain = lib.mkOption {

I do not have this option set on my personal mailserver. Deploying with this patch causes this evaluation error:

> error: The option `services.postsrsd.settings.srs-domain' was accessed but has no value defined. Try setting the option.

Setting `srs-domain` to `null` doesn't work. For reasons I don't understand, it makes it past the nixos module typecheck and fails in the `renderValue` function:

> error: postsrsd: unsupported value type in settings option

I don't know what we need to do to get the freeform rendering code to simply ignore this unset option.

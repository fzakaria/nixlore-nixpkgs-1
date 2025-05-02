From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/i18n: support "all" for extraLocales
Date: Fri, 02 May 2025 07:52:49 +0000
Message-ID: <403567.rc2071239132@nixpkgs.nixlore.dev>
In-Reply-To: <403567.patch.b94a794a6e5b@nixpkgs.nixlore.dev>
References: <403567@nixpkgs.nixlore.dev> <403567.patch.b94a794a6e5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403567#discussion_r2071239132
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/i18n.nix b/nixos/modules/config/i18n.nix
> @@ -6,13 +6,15 @@
> [...]
>          [ config.i18n.defaultLocale ]
> -        ++ config.i18n.extraLocales
> +        ++ (lib.optionals (builtins.isList config.i18n.extraLocales) config.i18n.extraLocales)
>          ++ (lib.attrValues (lib.filterAttrs (n: v: n != "LANGUAGE") config.i18n.extraLocaleSettings))
> -      );
> +      )
> +    )
> +    ++ (lib.optional (builtins.isString config.i18n.extraLocales) config.i18n.extraLocales);

This is a bit surprising - you add `"all"` to the list of `aggregatedLocales`? What if someone will use `extraLocales = [ "all" ];`?

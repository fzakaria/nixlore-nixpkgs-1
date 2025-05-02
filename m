From: "musjj" <musjj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/i18n: support "all" for extraLocales
Date: Fri, 02 May 2025 07:58:22 +0000
Message-ID: <403567.rc2071245329@nixpkgs.nixlore.dev>
In-Reply-To: <403567.rc2071239132@nixpkgs.nixlore.dev>
References: <403567@nixpkgs.nixlore.dev> <403567.rc2071239132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403567#discussion_r2071245329
X-GitHub-Login: musjj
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

The behavior for `extraLocales = [ "all" ]` remains unchanged in this PR, it behaves the same way as `extraLocales = [ "invalidWhatever" ]` or any other invalid locale input.

What this PR adds is the special value `"all"` that you can set like this:

```nix
i18n.extraLocales = "all";
```

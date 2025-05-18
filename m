From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] i18n: Add charset related settings
Date: Sun, 18 May 2025 15:49:16 +0000
Message-ID: <408307.rc2094562648@nixpkgs.nixlore.dev>
In-Reply-To: <408307.rc2094561906@nixpkgs.nixlore.dev>
References: <408307@nixpkgs.nixlore.dev> <408307.rc2094561906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408307#discussion_r2094562648
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/i18n.nix b/nixos/modules/config/i18n.nix
> @@ -5,15 +5,24 @@
> [...]
> -      )
> -    )
> +    [
> +      "${config.i18n.defaultLocale}/${config.i18n.defaultCharset}"
> +    ]
> +    ++ lib.pipe config.i18n.extraLocaleSettings [
> +      # TODO: Explain why is this filter added here...
> +      (lib.filterAttrs (n: v: n != "LANGUAGE"))

> $LANGUAGE specifies the preferred languages by the user, e.g. `de:en_US`
> 
> In my opinion it would be more robust to fail evaluation if `i18n.extraLocaleSettings.X` is set, and X doesn't start with `LC_`.

I investigated this a bit, and added a 3rd commit addressing this and explaining my opinion.

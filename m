From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stalwart-mail: include pre-defined spam-filter
Date: Sun, 23 Jun 2024 09:13:08 +0000
Message-ID: <321828.rc1650025535@nixpkgs.nixlore.dev>
In-Reply-To: <321828.rc1649825870@nixpkgs.nixlore.dev>
References: <321828@nixpkgs.nixlore.dev> <321828.rc1649825870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321828#discussion_r1650025535
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/stalwart-mail.nix b/nixos/modules/services/mail/stalwart-mail.nix
> @@ -62,6 +64,9 @@ in {
>        resolver.public-suffix = lib.mkDefault [
>          "file://${pkgs.publicsuffix-list}/share/publicsuffix/public_suffix_list.dat"
>        ];
> +      config.resource = {
> +        spam-filter = lib.mkIf cfg.spam-filter "file://${cfg.package}/etc/stalwart/spamfilter.toml";
> +      };

To clarify, as currently implemented in this PR:
- `services.stalwart-mail.spam-filter = true` sets `resource.spam-filter` to use the `spamfilter.toml` from the nix package,
- `services.stalwart-mail.spam-filter = false` does not set `resource.spam-filter`, which causes stalwart-mail to download `spamfilter.toml` at runtime.

In both cases, the default spam filter rules are applied, so the option does not have the expected effect.

To really disable the `spamfilter.toml`, one could try setting a path to a dummy empty toml file, or perhaps even `/dev/null`. But I don't think we should add an extra layer of confusion in the module.

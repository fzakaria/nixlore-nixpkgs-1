From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stalwart-mail: Fix spam-filter missing from `/etc`
Date: Sun, 06 Jul 2025 23:45:10 +0000
Message-ID: <422909.rc2188740315@nixpkgs.nixlore.dev>
In-Reply-To: <422909.rc2188162354@nixpkgs.nixlore.dev>
References: <422909@nixpkgs.nixlore.dev> <422909.rc2188162354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422909#discussion_r2188740315
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/stalwart-mail.nix b/nixos/modules/services/mail/stalwart-mail.nix
> @@ -107,7 +107,8 @@ in
>        resolver.public-suffix = lib.mkDefault [
>          "file://${pkgs.publicsuffix-list}/share/publicsuffix/public_suffix_list.dat"
>        ];
> -      spam-filter.resource = lib.mkDefault "file://${cfg.package}/etc/stalwart/spamfilter.toml";
> +      spam-filter.resource = lib.mkDefault "file://${cfg.package.spam-filter}/spam-filter.toml";
> +      spam-filter.auto-update = lib.mkDefault false;

This is already disabled by default, so explicitly setting it shouldn't make a difference. From https://stalw.art/docs/spamfilter/settings/general/#automatic-updates :

> Stalwart can be configured to automatically update the spam-filter rules on startup. This feature is disabled by default and can be enabled by setting the spam-filter.auto-update key to true.

As for downloading the `https://` URLs inside, I believe stalwart downloads them anyway. That setting seems to only affect this whether rules are reloaded on startup or not: https://github.com/stalwartlabs/stalwart/blob/b2f05254232a16873f260c527f327b9d3623b7f2/crates/common/src/manager/boot.rs#L413-L425

On a related note, it might make sense to set this option to `true` instead, so that it always refreshes the rules (and also the webadmin) from the specified files. Otherwise I think it only updates when a user clicks the button on the admin panel (?). I would like some input from nixpkgs stalwart maintainers on this one @happysalada @onny @oddlama @Pandapip1

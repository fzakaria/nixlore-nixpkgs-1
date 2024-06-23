From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stalwart-mail: include pre-defined spam-filter
Date: Sun, 23 Jun 2024 00:50:41 +0000
Message-ID: <321828.rc1649825870@nixpkgs.nixlore.dev>
In-Reply-To: <321828.patch.ac961ac498c8@nixpkgs.nixlore.dev>
References: <321828@nixpkgs.nixlore.dev> <321828.patch.ac961ac498c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321828#discussion_r1649825870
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

Out of the box, the stalwart-mail program automatically downloads the spamfilter rules from their website.
See: https://github.com/stalwartlabs/mail-server/blob/a1aa12f165e5a29e541e3cad798722d20993ac52/crates/common/src/manager/mod.rs#L37

Therefore, setting the proposed `spam-filter` option to `false` also results in the pre-defined spam filters to be used anyway.

That said, I do prefer having our packaged spam filter rules instead of letting the program automatically download configuration at runtime.

I propose not adding a specific option for this, and instead use the packaged rules with `mkDefault`.

```suggestion
      config.resource.spam-filter = lib.mkDefault  "file://${cfg.package}/etc/stalwart/spamfilter.toml";
```

From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stalwart-mail: include pre-defined spam-filter
Date: Sun, 23 Jun 2024 09:46:06 +0000
Message-ID: <321828.rc1650031939@nixpkgs.nixlore.dev>
In-Reply-To: <321828.rc1649825870@nixpkgs.nixlore.dev>
References: <321828@nixpkgs.nixlore.dev> <321828.rc1649825870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321828#discussion_r1650031939
X-GitHub-Login: Shawn8901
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

I didn't meant to disable spam filter, but use the downloaded.
And my doubt is that setting that to something like false will raise an error (and downloading it after that anyways), but I like to prevent a possible error in the log.

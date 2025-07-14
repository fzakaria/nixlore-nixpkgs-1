From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/postsrd: settings option, hardening, postfix integration
Date: Mon, 14 Jul 2025 22:44:14 +0000
Message-ID: <424954.rc2205945138@nixpkgs.nixlore.dev>
In-Reply-To: <424954.rc2205428930@nixpkgs.nixlore.dev>
References: <424954@nixpkgs.nixlore.dev> <424954.rc2205428930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424954#discussion_r2205945138
X-GitHub-Login: mweinelt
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

The srs-domain field was nullable, but I forgot filtering out null values in the resulting config. Fixed.

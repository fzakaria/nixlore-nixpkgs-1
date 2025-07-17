From: "1randomguy" <1randomguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/ddclient: generic secrets
Date: Thu, 17 Jul 2025 20:10:51 +0000
Message-ID: <423898.rc2214200395@nixpkgs.nixlore.dev>
In-Reply-To: <423898.rc2204027976@nixpkgs.nixlore.dev>
References: <423898@nixpkgs.nixlore.dev> <423898.rc2204027976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423898#discussion_r2214200395
X-GitHub-Login: 1randomguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ddclient.nix b/nixos/modules/services/networking/ddclient.nix
> @@ -126,6 +134,16 @@ in
> [...]
>  
> +      secretsFile = lib.mkOption {
> +        default = null;
> +        type = nullOr str;
> +        description = ''
> +          A file containing the secrets for the dynamic DNS provider.
> +          This file should contain lines of valid secrets in the format specified by the ddclient documentation.
> +          If this option is set, it overrides the `passwordFile` option.

I like the assertion, but shouldn't then also be there an assertion for passwordFile/the protocol being nslookup? Also, would I use this here [https://ryantm.github.io/nixpkgs/functions/library/asserts/](https://ryantm.github.io/nixpkgs/functions/library/asserts/)? I've never done asserts in nix so far.

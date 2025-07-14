From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/ddclient: generic secrets
Date: Mon, 14 Jul 2025 07:19:14 +0000
Message-ID: <423898.rc2204027976@nixpkgs.nixlore.dev>
In-Reply-To: <423898.patch.6ad9c8f08e66@nixpkgs.nixlore.dev>
References: <423898@nixpkgs.nixlore.dev> <423898.patch.6ad9c8f08e66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423898#discussion_r2204027976
X-GitHub-Login: bjornfor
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

> If this option is set, it overrides the `passwordFile` option.

We can add an assertion to avoid surprises here.

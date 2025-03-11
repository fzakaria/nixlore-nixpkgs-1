From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/opendkim: Add selector in multi domain
Date: Tue, 11 Mar 2025 15:58:37 +0000
Message-ID: <381432.rc1989631194@nixpkgs.nixlore.dev>
In-Reply-To: <381432.patch.a36cde347ce9@nixpkgs.nixlore.dev>
References: <381432@nixpkgs.nixlore.dev> <381432.patch.a36cde347ce9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381432#discussion_r1989631194
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/opendkim.nix b/nixos/modules/services/mail/opendkim.nix
> @@ -133,16 +207,51 @@ in
> [...]
> +            )}
> +            EOF
> +          ''
> +        else
> +          ''
> +            cd "${cfg.keyPath}"
> +            if ! test -f ${cfg.selector}.private; then
> +              ${pkgs.opendkim}/bin/opendkim-genkey -b ${toString cfg.keySize} -s ${cfg.selector} -d all-domains-generic-key

We should probably add a package option, too.

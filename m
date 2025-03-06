From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/opendkim: Add selector in multi domain
Date: Thu, 06 Mar 2025 19:00:39 +0000
Message-ID: <381432.rc1983904924@nixpkgs.nixlore.dev>
In-Reply-To: <381432.patch.a36cde347ce9@nixpkgs.nixlore.dev>
References: <381432@nixpkgs.nixlore.dev> <381432.patch.a36cde347ce9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381432#discussion_r1983904924
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/opendkim.nix b/nixos/modules/services/mail/opendkim.nix
> @@ -133,16 +207,51 @@ in
> [...]
> +            if ! test -f ${cfg.selector}.private; then
> +              ${pkgs.opendkim}/bin/opendkim-genkey -b ${toString cfg.keySize} -s ${cfg.selector} -d all-domains-generic-key
> +              echo "Generated OpenDKIM key! Please update your DNS settings:\n"
> +              echo "-------------------------------------------------------------"
> +              cat ${cfg.selector}.txt
> +              echo "-------------------------------------------------------------"
> +            fi
> +          '';

Not sure what we are doing here, but that's just my skill issue/unfamiliarity with the package, I suppose.

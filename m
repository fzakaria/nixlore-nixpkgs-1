From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nixos: replace activationScripts 2/x
Date: Wed, 29 Nov 2023 17:13:28 +0000
Message-ID: <267983.rc1409623897@nixpkgs.nixlore.dev>
In-Reply-To: <267983.patch.65ff518a0d56@nixpkgs.nixlore.dev>
References: <267983@nixpkgs.nixlore.dev> <267983.patch.65ff518a0d56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267983#discussion_r1409623897
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/ipa.nix b/nixos/modules/security/ipa.nix
> @@ -181,25 +181,30 @@ in {
> [...]
> +      before = [ "sysinit.target" ];
> +      unitConfig.DefaultDependencies = false;
> +      script = ''
> +        # libcurl requires a hard copy of the certificate
> +        if ! ${pkgs.diffutils}/bin/diff ${cfg.certificate} /etc/ipa/ca.crt > /dev/null 2>&1; then
> +          rm -f /etc/ipa/ca.crt
> +          cp ${cfg.certificate} /etc/ipa/ca.crt
> +        fi

Future: this looks like a `tmpfiles` `C` rule.

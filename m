From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nixos: replace activationScripts 2/x
Date: Wed, 29 Nov 2023 17:14:10 +0000
Message-ID: <267983.rc1409624999@nixpkgs.nixlore.dev>
In-Reply-To: <267983.patch.65ff518a0d56@nixpkgs.nixlore.dev>
References: <267983@nixpkgs.nixlore.dev> <267983.patch.65ff518a0d56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267983#discussion_r1409624999
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/ipa.nix b/nixos/modules/security/ipa.nix
> @@ -181,25 +181,30 @@ in {
> [...]
> +            In order to complete FreeIPA integration, please join the domain by completing the following steps:
> +            1. Authenticate as an IPA user authorized to join new hosts, e.g. kinit admin@${cfg.realm}
> +            2. Join the domain and obtain the keytab file: ipa-join
> +            3. Install the keytab file: sudo install -m 600 krb5.keytab /etc/
> +            4. Restart sssd systemd service: sudo systemctl restart sssd
> +
> +        EOF
> +        fi

Future: this looks like a `tmpfiles` `f` rule.

From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/postsrd: settings option, hardening, postfix integration
Date: Mon, 14 Jul 2025 22:20:20 +0000
Message-ID: <424954.rc2205922997@nixpkgs.nixlore.dev>
In-Reply-To: <424954.rc2205338394@nixpkgs.nixlore.dev>
References: <424954@nixpkgs.nixlore.dev> <424954.rc2205338394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424954#discussion_r2205922997
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/postsrsd.nix b/nixos/modules/services/mail/postsrsd.nix
> @@ -62,24 +87,117 @@ in
> [...]
> +                Secrets are passed using `LoadCredential=` on the systemd unit,
> +                so this options is read-only.
> +
> +                Configure {option}`services.postsrsd.secretsFile` instead.
> +              '';
> +            };
> +
> +            separator = lib.mkOption {

This adds a useful eval time type check while advertising the default. I think it is not harmful to keep it around and add the upstream notice about not changing it.

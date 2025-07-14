From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/postsrd: settings option, hardening, postfix integration
Date: Mon, 14 Jul 2025 16:29:28 +0000
Message-ID: <424954.rc2205338394@nixpkgs.nixlore.dev>
In-Reply-To: <424954.patch.c915f104b0c8@nixpkgs.nixlore.dev>
References: <424954@nixpkgs.nixlore.dev> <424954.patch.c915f104b0c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424954#discussion_r2205338394
X-GitHub-Login: jfly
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

Question: As we're making some changes here, would it be in line with RFC 42's philosophy to drop this setting entirely? It doesn't feel like a "commonly used setting". From https://github.com/roehling/postsrsd/blob/a20e0b646c87f13cc013dd8aa8c221283a5a06b1/doc/postsrsd.conf#L124-L125:

> Unless you have a very good reason, you should leave this setting at its default.

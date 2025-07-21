From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/postfix: modernize, cleanup
Date: Mon, 21 Jul 2025 20:47:20 +0000
Message-ID: <416840.rc2220290491@nixpkgs.nixlore.dev>
In-Reply-To: <416840.patch.7f52135a59b6@nixpkgs.nixlore.dev>
References: <416840@nixpkgs.nixlore.dev> <416840.patch.7f52135a59b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416840#discussion_r2220290491
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/postfix.nix b/nixos/modules/services/mail/postfix.nix
> @@ -571,93 +510,254 @@ in
> [...]
> +
> +                  <https://www.postfix.org/postconf.5.html#mydestination>
> +                '';
> +              };
> +
> +              myhostname = mkOption {
> +                type = with types; nullOr types.str;
> +                default = "${config.networking.hostName}.localdomain";

Not sure if this should be null so people can set it using `mydomain`.

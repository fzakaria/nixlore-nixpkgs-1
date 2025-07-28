From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/postfix: modernize, cleanup
Date: Mon, 28 Jul 2025 14:48:12 +0000
Message-ID: <416840.rc2236803158@nixpkgs.nixlore.dev>
In-Reply-To: <416840.rc2220290491@nixpkgs.nixlore.dev>
References: <416840@nixpkgs.nixlore.dev> <416840.rc2220290491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416840#discussion_r2236803158
X-GitHub-Login: mweinelt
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

Set to null and explained the default as well as the relationship to `mydomain`.

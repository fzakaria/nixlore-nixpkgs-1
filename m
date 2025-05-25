From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/dovecot: 2.3.21.1 -> 2.4.0
Date: Sun, 25 May 2025 18:06:44 +0000
Message-ID: <388463.rc2106269293@nixpkgs.nixlore.dev>
In-Reply-To: <388463.rc2094143437@nixpkgs.nixlore.dev>
References: <388463@nixpkgs.nixlore.dev> <388463.rc2094143437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388463#discussion_r2106269293
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/dovecot.nix b/nixos/modules/services/mail/dovecot.nix
> @@ -272,22 +210,147 @@ let
> [...]
> +                ++ [
> +                  (listOf (oneOf atom))
> +                ]
> +              )
> +            );
> +          in
> +          settingsType;
> +      };

Just commenting for the record, dovecot's config seems to use the same (or very similar) format to libconfuse, so this is related to the efforts in https://github.com/NixOS/nixpkgs/issues/401565 trying to come up with a generic design for representing such a config format as RFC42 nix.

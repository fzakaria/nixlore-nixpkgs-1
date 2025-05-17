From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/dovecot: 2.3.21.1 -> 2.4.0
Date: Sat, 17 May 2025 15:28:21 +0000
Message-ID: <388463.rc2094149675@nixpkgs.nixlore.dev>
In-Reply-To: <388463.rc2094143437@nixpkgs.nixlore.dev>
References: <388463@nixpkgs.nixlore.dev> <388463.rc2094143437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388463#discussion_r2094149675
X-GitHub-Login: dblsaiko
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

Ah, it would be infinitely recursive submodules. Is that the problem?

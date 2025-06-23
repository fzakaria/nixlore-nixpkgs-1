From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/postfix: modernize, cleanup
Date: Mon, 23 Jun 2025 19:40:38 +0000
Message-ID: <416840.rc2162405293@nixpkgs.nixlore.dev>
In-Reply-To: <416840.rc2162389656@nixpkgs.nixlore.dev>
References: <416840@nixpkgs.nixlore.dev> <416840.rc2162389656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416840#discussion_r2162405293
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/postfix.nix b/nixos/modules/services/mail/postfix.nix
> @@ -604,6 +516,152 @@ in
> [...]
> +                  str
> +                  (listOf str)
> +                ]);
> +              default = [
> +                "$myhostname"
> +                "localhost.$mydomain"
> +                "localhost"
> +              ];

Why create the extra work for ourselves then?  Given the previous maintenance history of this module I'm not at all convinced we'll remember or feel empowered to update anything.

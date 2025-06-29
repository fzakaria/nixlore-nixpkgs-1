From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/corteza: init, nixosTests.corteza: init
Date: Sun, 29 Jun 2025 07:23:31 +0000
Message-ID: <420428.rc2173629864@nixpkgs.nixlore.dev>
In-Reply-To: <420428.rc2171419918@nixpkgs.nixlore.dev>
References: <420428@nixpkgs.nixlore.dev> <420428.rc2171419918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420428#discussion_r2173629864
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/corteza.nix b/nixos/tests/corteza.nix
> @@ -0,0 +1,49 @@
> [...]
> +      };
> +
> +      systemd.services.corteza = {
> +        requires = [ "postgresql.service" ];
> +        after = [ "postgresql.service" ];
> +      };
> +
> +      services.postgresql = {

> beginners who want to experience the power of Nix/NixOS firsthand **before** they decide to invest more time and effort learning it

Yeah you are right and this is a good use case that we need to take into consideration.

The main reason I prefer not to include database configurations is that if we want the users to know how to configure databases, then we should instruct them to check out the upstream documentation.

> it could also be argued that such configurations will give users a better idea of how NixOS works, internally, so it might be useful to strike a balance between the two.

> beginners can just use the options until they're comfortable configuring their own databases

This is another reason I'm in favor of have example NixOS VM tests as they will give a better insight into how the entire configuration works together.

The database configurations we included is not usable modules and options, but instead examples, which could be against the spirit of [RFC 42](https://github.com/NixOS/rfcs/blob/master/rfcs/0042-config-option.md) and [nixos/README.md](https://github.com/NixOS/nixpkgs/blob/master/nixos/README.md), which encourages valuable options and actually allows us to not include them.  In this way we are also trying to solve problems that should be handled by the upstream.

> NixOS modules with dozens of options aren't optimal for these reasons:
> - Responsibility for backwards compatibility is now not only in upstream, but also on our side.
> - Making a module with many options is a one-way ticket, because options can't really be removed again. Smaller modules however can always scale up to more needs with more options.

> Defaults may only be omitted if both:
> 1. The user is required to set the default in order to properly use the service.
> 2. The lack of a default does not break evaluation when the module is not enabled.

Thanks to both of you for your insightful thoughts.  While I have reservations about the problem, I'll add both `database.createLocally` and `DB_DSN` checks to ensure sane configurations.  We certainly would need some more discussions on the best practices in the future, but this shouldn't stop us from solving the issue at hand.

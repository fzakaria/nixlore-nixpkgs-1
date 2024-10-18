From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/modules/virtualisation: additional configuration options
Date: Fri, 18 Oct 2024 23:51:11 +0000
Message-ID: <349537.rc1807111802@nixpkgs.nixlore.dev>
In-Reply-To: <349537.patch.5a33c1043f0e@nixpkgs.nixlore.dev>
References: <349537@nixpkgs.nixlore.dev> <349537.patch.5a33c1043f0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349537#discussion_r1807111802
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/oci-containers.nix b/nixos/modules/virtualisation/oci-containers.nix
> @@ -262,13 +309,79 @@ let
> [...]
> +            Capabilities to drop from container
> +          '';
> +          example = literalExpression ''
> +            [
> +              SYS_ADMIN
> +            ]
> +          '';
> +        };

A type that's nicer to use instead of these two options would be `lazyAttrsOf (nullOr bool)`. Now that doesn't have built-in checking of the attribute names, but it does allow for better control of overriding, allowing `mkDefault true` and `mkForce false` for example.

That's [what arion does](https://docs.hercules-ci.com/arion/options#_services_name_service_capabilities) for example, but it doesn't check the names; I think docker compose checks it later.
You could check the attribute names by adding to `assertions`.

A parameter for checking the names would be a nice addition to [`attrsWith`](https://github.com/NixOS/nixpkgs/pull/344216) when that lands.

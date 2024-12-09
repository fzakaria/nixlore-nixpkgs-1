From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/modules/virtualisation: additional configuration options
Date: Mon, 09 Dec 2024 10:53:19 +0000
Message-ID: <349537.rc1875772153@nixpkgs.nixlore.dev>
In-Reply-To: <349537.rc1874770190@nixpkgs.nixlore.dev>
References: <349537@nixpkgs.nixlore.dev> <349537.rc1874770190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349537#discussion_r1875772153
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/oci-containers.nix b/nixos/modules/virtualisation/oci-containers.nix
> @@ -247,192 +254,311 @@ let
> [...]
> +            Capabilities to drop from container
> +          '';
> +          example = literalExpression ''
> +            {
> +              SYS_ADMIN = true;
> +            {
> +          '';
> +        };

We don't have a defined process for this, and I believe that's a good thing.
Despite occasionally being the right thing to ask, "we need more data" is also a really good way to kill an effort.
Also data is not enough to drive development. We also need "human" factors like reasoning and creative thinking to make that work.

I think the crux of the disagreement here is whether or not we should "improve" the things when we wrap or integrate them.
This isn't unique to these flags. It happens all the time. At a large scale we resolve this tension by having both Nixpkgs and NixOS, but even within NixOS, we have multiple layers of abstraction, defined not so much by software component boundaries, but by a causal relationship between options. For instance, we have `services.something` options, which affects `systemd` options, which affect `environment.etc`. This is good, because we can't make assumptions about the level of abstraction users need to work with, and each "layer" can generally be worked with simultaneously without creating conflict.

A similar pattern is possible with RFC-42 style `settings`, where a service option can effect a high level, perhaps NixOS-specific behavior by contributing to the `settings` option.
In this situation, the `settings` correspond directly to an existing configuration format, so they cover the need for the config to be easy to manipulate for existing users of that service.
In this case, the `extraOptions` cover that need.

RFC 42 provides a [recommendation about option quantity](https://github.com/NixOS/rfcs/blob/master/rfcs/0042-config-option.md#part-2-balancing-module-option-count)

> Quality is encouraged over quantity: Authors should spend more time on writing documentation, NixOS tests or useful high-level abstractions.

By adding support for overriding, we make these options/option more useful, and we _abstract away_ the ambiguous and incorrect inputs.

(Also we probably have a bug if the backend doesn't throw an error when a capability is both added and removed. Haven't checked.)

From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ft: add systemd hardening helpers
Date: Tue, 13 Feb 2024 14:58:52 +0000
Message-ID: <288418.rc1488021139@nixpkgs.nixlore.dev>
In-Reply-To: <288418.rc1487747020@nixpkgs.nixlore.dev>
References: <288418@nixpkgs.nixlore.dev> <288418.rc1487747020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288418#discussion_r1488021139
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/systemd-harden.nix b/nixos/modules/security/systemd-harden.nix
> @@ -0,0 +1,115 @@
> [...]
> +
> +        ipSockets = lib.mkOption {
> +          type = types.bool;
> +          default = false;
> +          description = lib.mdDoc ''
> +          Allow using AF_INET and AF_INET6
> +          '';
> +        };

I meant negation on another level; the actual effect on the resulting service.

Currently, the options mostly say "enable \<hardening>/\<restriction>". These then enable restrictions internally which has the effect of *disabling* the service from doing some things; if you set the option true, the service would *lose* the ability to do some thing.

What I meant was to turn them into "allow \<restricted thing>" instead. For example: `fullProc`, `nonNixExec`, `ipSockets`. Internally, these would disable a set of restrictions but the effect of that is that the service would be *enabled* to do these things; if you set the option true, the service would *gain* an ability to do some thing.

Do you see what I mean?

> if the NixOS modules approach is to take only one of these routes, then I will oblige.

There is no standard for this that I'm aware of.

This is just about generally designing the interface well and one part of that is consistency. Ideally we would have consistency across all of NixOS but that's a harder problem to solve. Local consistency is achievable though and we should strive for it.

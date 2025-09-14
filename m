From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/firewalld: init
Date: Sun, 14 Sep 2025 10:38:19 +0000
Message-ID: <398587.rc2347247463@nixpkgs.nixlore.dev>
In-Reply-To: <398587.patch.cb2857835654@nixpkgs.nixlore.dev>
References: <398587@nixpkgs.nixlore.dev> <398587.patch.cb2857835654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398587#discussion_r2347247463
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/firewalld/zone.nix b/nixos/modules/services/networking/firewalld/zone.nix
> @@ -0,0 +1,275 @@
> [...]
> +        };
> +        rules = mkOption {
> +          type = listOf (format.type);
> +          description = "Rich rules for the zone.";
> +          default = [ ];
> +        };
> +      };
> +    });

I wonder if it'd be possible to re-think a lot of these large option declarations with an RFC42-style freeform option?

I've not looked closely enough at the specific lines I'm commenting on. Rather, I'm asking more generally about the firewalld options more generally, whether some of them could be less explicit and more freeform?

Freeform options are great for increasing flexibility and reducing maintenance burden.

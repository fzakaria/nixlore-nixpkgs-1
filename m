From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/firewalld: init
Date: Sat, 20 Sep 2025 05:13:48 +0000
Message-ID: <398587.rc2365320956@nixpkgs.nixlore.dev>
In-Reply-To: <398587.rc2347247463@nixpkgs.nixlore.dev>
References: <398587@nixpkgs.nixlore.dev> <398587.rc2347247463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398587#discussion_r2365320956
X-GitHub-Login: Prince213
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

The problem here is that you need tricky conversions to make a valid XML.  I would be happy if there's another way but I haven't found one yet.  On the other hand the types are loosely based on the manual pages so I don't think that would be a problem.

From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/firewalld: init
Date: Sat, 20 Sep 2025 05:11:16 +0000
Message-ID: <398587.rc2365320342@nixpkgs.nixlore.dev>
In-Reply-To: <398587.rc2347233816@nixpkgs.nixlore.dev>
References: <398587@nixpkgs.nixlore.dev> <398587.rc2347233816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398587#discussion_r2365320342
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/firewalld/lib.nix b/nixos/modules/services/networking/firewalld/lib.nix
> @@ -0,0 +1,55 @@
> [...]
> +              to = mkOption { type = port; };
> +            };
> +          });
> +        in
> +        if optional then (nullOr type) else type;
> +      description = "";
> +      apply =
> +        value: if builtins.isAttrs value then "${toString value.from}-${toString value.to}" else value;

I wonder how useful would this be.  The typical use would be to use the values from the configurations of some services here, which means that if a user wants to use the ports, then it's better to consult the services' settings directly.

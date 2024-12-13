From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/xkb: extract from xserver
Date: Fri, 13 Dec 2024 13:23:55 +0000
Message-ID: <308475.rc1883932073@nixpkgs.nixlore.dev>
In-Reply-To: <308475.rc1723105653@nixpkgs.nixlore.dev>
References: <308475@nixpkgs.nixlore.dev> <308475.rc1723105653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308475#discussion_r1883932073
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/xkb.nix b/nixos/modules/config/xkb.nix
> @@ -57,17 +57,29 @@ in
> [...]
> +        ''
> +          ${lib.optionalString (
> +            config.environment.sessionVariables ? XKB_CONFIG_ROOT
> +          ) "export XKB_CONFIG_ROOT=${config.environment.sessionVariables.XKB_CONFIG_ROOT}"}
> +          XKB_CONFIG_ROOT="$dir" xkbvalidate "$model" "$layout" "$variant" "$options"
> +          touch "$out"
> +        ''
> +    );

This PR is going to get less and less commits the more often I rebase and the more review feedback there is going to be because it is super hard to keep track of all of those changes and more than once I fixed up the commits into the wrong one.

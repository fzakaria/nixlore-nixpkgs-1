From: "isabelroses" <isabelroses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/anubis: init module
Date: Sun, 23 Mar 2025 10:49:18 +0000
Message-ID: <392018.rc2009076050@nixpkgs.nixlore.dev>
In-Reply-To: <392018.patch.cadf4cfc8307@nixpkgs.nixlore.dev>
References: <392018@nixpkgs.nixlore.dev> <392018.patch.cadf4cfc8307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392018#discussion_r2009076050
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/anubis.nix b/nixos/modules/services/networking/anubis.nix
> @@ -0,0 +1,314 @@
> [...]
> +            Freeform configuration via environment variables for Anubis.
> +
> +            See [the documentation](https://anubis.techaro.lol/docs/admin/installation) for a complete list of
> +            available environment variables.
> +          '';
> +          type = types.submodule ([
> +            {
> +              freeformType = types.attrsOf (types.anything);

Since we are configuring env vars it may make sense to limit them to this list. Since they should be relatively simple in terms of data. 
```suggestion
              freeformType = types.attrsOf (
                types.nullOr (
                  types.oneOf [
                    types.str
                    types.int
                    types.bool
                  ]
                )
              );
```

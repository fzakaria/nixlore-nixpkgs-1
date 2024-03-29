From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/monado: refactor
Date: Fri, 29 Mar 2024 10:42:39 +0000
Message-ID: <299841.rc1544349319@nixpkgs.nixlore.dev>
In-Reply-To: <299841.patch.15837e64e921@nixpkgs.nixlore.dev>
References: <299841@nixpkgs.nixlore.dev> <299841.patch.15837e64e921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299841#discussion_r1544349319
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/monado.nix b/nixos/modules/services/hardware/monado.nix
> @@ -29,6 +29,18 @@ in
>  
>      highPriority = mkEnableOption "high priority capability for monado-service"
>        // mkOption { default = true; };
> +
> +    environment = mkOption {
> +      type = types.attrsOf types.str;

Maybe we can use the same type as systemd's `environment` option

```suggestion
      type = with types; attrsOf (nullOr (oneOf [ str path package ]));
```

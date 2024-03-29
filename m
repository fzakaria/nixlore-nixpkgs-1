From: "PassiveLemon" <PassiveLemon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/monado: refactor
Date: Fri, 29 Mar 2024 19:10:21 +0000
Message-ID: <299841.rc1544795968@nixpkgs.nixlore.dev>
In-Reply-To: <299841.rc1544349319@nixpkgs.nixlore.dev>
References: <299841@nixpkgs.nixlore.dev> <299841.rc1544349319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299841#discussion_r1544795968
X-GitHub-Login: PassiveLemon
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

What is the purpose of nullOr? Also why path and package? As far as I can see in the Monado env vars, only strings and numbers are used

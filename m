From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services/hardware/undervolt: Fix several issues
Date: Thu, 20 Jun 2024 20:12:03 +0000
Message-ID: <320288.rc1648077250@nixpkgs.nixlore.dev>
In-Reply-To: <320288.patch.a9507243728e@nixpkgs.nixlore.dev>
References: <320288@nixpkgs.nixlore.dev> <320288.patch.a9507243728e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320288#discussion_r1648077250
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/undervolt.nix b/nixos/modules/services/hardware/undervolt.nix
> @@ -8,12 +8,22 @@ let
> [...]
> +    (cfg.coreOffset != null) ||
> +    (cfg.gpuOffset != null) ||
> +    (cfg.uncoreOffset != null) ||
> +    (cfg.analogioOffset != null) ||
> +    (cfg.temp != null) ||
> +    (cfg.tempBat != null) ||
> +    (cfg.turbo != null) ||
> +    (cfg.p1.limit != null) ||

in light of the assertion below:
```suggestion
    (cfg.p1.limit != null) &&
```

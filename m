From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pid-fan-controller: init at 0.1.1, nixos/pid-fan-controller: init
Date: Mon, 23 Sep 2024 11:08:37 +0000
Message-ID: <336849.rc1771209410@nixpkgs.nixlore.dev>
In-Reply-To: <336849.patch.16ca4e3f447f@nixpkgs.nixlore.dev>
References: <336849@nixpkgs.nixlore.dev> <336849.patch.16ca4e3f447f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336849#discussion_r1771209410
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/pid-fan-controller.nix b/nixos/modules/services/hardware/pid-fan-controller.nix
> @@ -0,0 +1,190 @@
> [...]
> +      cutoff = lib.mkOption {
> +        default = false;
> +        type = lib.types.bool;
> +        description = "Whether to stop the fan when `minPwm` is reached";
> +      };
> +      heatPressureSrcs = lib.mkOption {
> +        type = lib.types.nonEmptyListOf lib.types.str;
> +        description = "Heat pressure sources affected by the fan";

```suggestion
        description = "List of heat pressure sources affected by the fan.";
```

An example on how to set this option would be nice.

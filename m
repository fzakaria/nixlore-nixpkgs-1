From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fanctrl: init at 1.0.3; add nixos module
Date: Thu, 26 Jun 2025 21:58:38 +0000
Message-ID: <388514.rc2170103049@nixpkgs.nixlore.dev>
In-Reply-To: <388514.rc2169894998@nixpkgs.nixlore.dev>
References: <388514@nixpkgs.nixlore.dev> <388514.rc2169894998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388514#discussion_r2170103049
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/fw-fanctrl.nix b/nixos/modules/hardware/fw-fanctrl.nix
> @@ -0,0 +1,138 @@
> [...]
> +        Restart = "always";
> +        ExecStart =
> +          let
> +            configFile =
> +              if cfg.config.strategies == null then
> +                "${pkgs.fw-fanctrl}/share/fw-fanctrl/config.json"
> +              else
> +                pkgs.writeText "fw-fanctrl-config.json" (builtins.toJSON cfg.config);

> And where should I execute the `jq`?

You could do it at build-time e.g. using `runCommand` (which I think I would prefer in this case) or at runtime in the systemd service's `preStart`.

> what is valid if I set for example defaultStrategy, the default or the option set by the user

If the user specifies a value, this value is used. Otherwise the default value is used.

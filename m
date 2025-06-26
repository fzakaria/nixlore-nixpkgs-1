From: "Svenum" <Svenum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fanctrl: init at 1.0.3; add nixos module
Date: Thu, 26 Jun 2025 20:24:04 +0000
Message-ID: <388514.rc2169924944@nixpkgs.nixlore.dev>
In-Reply-To: <388514.rc2169894998@nixpkgs.nixlore.dev>
References: <388514@nixpkgs.nixlore.dev> <388514.rc2169894998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388514#discussion_r2169924944
X-GitHub-Login: Svenum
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

And where should I execute the `jq`? I don't understand, where to do it, and what is valid if I set for example `defaultStrategy`, the default or the option set by the user?

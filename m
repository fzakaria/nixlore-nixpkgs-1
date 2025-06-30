From: "Svenum" <Svenum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fanctrl: init at 1.0.3; add nixos module
Date: Mon, 30 Jun 2025 06:43:26 +0000
Message-ID: <388514.rc2174339059@nixpkgs.nixlore.dev>
In-Reply-To: <388514.rc2172079342@nixpkgs.nixlore.dev>
References: <388514@nixpkgs.nixlore.dev> <388514.rc2172079342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388514#discussion_r2174339059
X-GitHub-Login: Svenum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/fw-fanctrl.nix b/nixos/modules/hardware/fw-fanctrl.nix
> @@ -0,0 +1,132 @@
> [...]
> +          let
> +            configFile =
> +              if cfg.config.strategies == null then
> +                "${pkgs.fw-fanctrl}/share/fw-fanctrl/config.json"
> +              else
> +                pkgs.runCommand "configFile" { } ''
> +                  mkdir -p $out/share/fw-fanctrl
> +                  ${lib.getExe pkgs.jq} -s '.[0] * .[1]' ${pkgs.fw-fanctrl}/share/fw-fanctrl/config.json ${pkgs.writeText "fw-fanctrl-config.json" (builtins.toJSON cfg.config)} > $out/share/fw-fanctrl/config.json

done

From: "Svenum" <Svenum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fanctrl: init at 1.0.3; add nixos module
Date: Thu, 26 Jun 2025 20:21:51 +0000
Message-ID: <388514.rc2169919370@nixpkgs.nixlore.dev>
In-Reply-To: <388514.rc2169890180@nixpkgs.nixlore.dev>
References: <388514@nixpkgs.nixlore.dev> <388514.rc2169890180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388514#discussion_r2169919370
X-GitHub-Login: Svenum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/fw-fanctrl.nix b/nixos/modules/hardware/fw-fanctrl.nix
> @@ -0,0 +1,138 @@
> [...]
> +    assertions = [
> +      {
> +        assertion = (cfg.config.strategies != null) && (cfg.config.defaultStrategy != null);
> +        message = ''
> +          Both `hardware.fw-fanctrl.config.strategies` and `hardware.fw-fanctrl.config.defaultStrategy`
> +          must be set together, or neither.
> +        '';
> +      }

You are right the `&&` must be replaced with `==`

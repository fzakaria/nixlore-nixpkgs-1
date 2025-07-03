From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fanctrl: init at 1.0.3; add nixos module
Date: Thu, 03 Jul 2025 17:03:04 +0000
Message-ID: <388514.rc2183278568@nixpkgs.nixlore.dev>
In-Reply-To: <388514.rc2183257237@nixpkgs.nixlore.dev>
References: <388514@nixpkgs.nixlore.dev> <388514.rc2183257237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388514#discussion_r2183278568
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/fw-fanctrl.nix b/nixos/modules/hardware/fw-fanctrl.nix
> @@ -0,0 +1,130 @@
> [...]
> +let
> +  cfg = config.hardware.fw-fanctrl;
> +
> +  configFormat = pkgs.formats.json { };
> +  configOption = configFormat.generate "config.json" cfg.config;
> +
> +  configFile = pkgs.runCommand "configFile" { } ''
> +    mkdir -p $out/share/fw-fanctrl

also you don't need to create an extra file within `$out` at all, you can just do `jq ... > $out`

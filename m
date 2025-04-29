From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fanctrl: init at 1.0.3; add nixos module
Date: Tue, 29 Apr 2025 14:24:23 +0000
Message-ID: <388514.rc2066682843@nixpkgs.nixlore.dev>
In-Reply-To: <388514.patch.cfe95170f104@nixpkgs.nixlore.dev>
References: <388514@nixpkgs.nixlore.dev> <388514.patch.cfe95170f104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388514#discussion_r2066682843
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/fw-fanctrl.nix b/nixos/modules/hardware/fw-fanctrl.nix
> @@ -0,0 +1,125 @@
> [...]
> +  config = lib.mkIf cfg.enable {
> +    environment.systemPackages = with pkgs; [
> +      fw-fanctrl
> +      fw-ectool
> +    ];
> +
> +    environment.etc."fw-fanctrl/config.json" = {
> +      text = if cfg.config != { } then builtins.toJSON cfg.config else builtins.toJSON defaultConfig;

maybe use `source = ...` here (at least if `cfg.config == { }`), so you don't have to read the default `config.json` at eval time

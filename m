From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fanctrl: init at 1.0.3; add nixos module
Date: Tue, 29 Apr 2025 14:15:13 +0000
Message-ID: <388514.rc2066645528@nixpkgs.nixlore.dev>
In-Reply-To: <388514.patch.cfe95170f104@nixpkgs.nixlore.dev>
References: <388514@nixpkgs.nixlore.dev> <388514.patch.cfe95170f104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388514#discussion_r2066645528
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/fw-fanctrl.nix b/nixos/modules/hardware/fw-fanctrl.nix
> @@ -0,0 +1,125 @@
> [...]
> +
> +let
> +  cfg = config.hardware.fw-fanctrl;
> +  defaultConfig = lib.importJSON "${pkgs.fw-fanctrl}/share/fw-fanctrl/config.json";
> +in
> +{
> +  options.hardware.fw-fanctrl = {
> +    enable = lib.mkEnableOption "Enable fw-fanctrl systemd service and install the needed packages.";

```suggestion
    enable = lib.mkEnableOption "the fw-fanctrl systemd service and install the needed packages";
```

see https://github.com/NixOS/nixpkgs/blob/master/lib/options.nix#L187

From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/logiops: init
Date: Sat, 10 Feb 2024 13:42:26 +0000
Message-ID: <287399.rc1485113921@nixpkgs.nixlore.dev>
In-Reply-To: <287399.patch.14d265d20e3d@nixpkgs.nixlore.dev>
References: <287399@nixpkgs.nixlore.dev> <287399.patch.14d265d20e3d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287399#discussion_r1485113921
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/logiops.nix b/nixos/modules/services/hardware/logiops.nix
> @@ -0,0 +1,164 @@
> [...]
> +      '';
> +    };
> +  };
> +
> +  config = mkIf cfg.enable {
> +    environment.etc."logid.cfg".text = ''
> +      ${cfg.extraConfig}
> +    '';

The last PR (#167388) was halted due to work on the libconfig generator (#208747, #246115). The generator is now complete, with a type and lib and all, so let's use that instead.
```suggestion
  cfg = config.services.keyd;
  format = pkgs.formats.logiops { };
in {
  options.services.logiops = {
    enable = mkEnableOption "logiops, an unofficial userspace driver for HID++ Logitech devices";

    settings = mkOption {
      type = types.submodule {
        freeformType = format.type;
      };
      description = ''
        Configuration for logiops.
        
        See <https://github.com/PixlOne/logiops/wiki/Configuration> for more details.
        Also see <https://github.com/PixlOne/logiops/blob/main/logid.example.cfg> for an examle config.
      '';
      default = { };
    };
  };

  config = mkIf cfg.enable {
    environment.etc."logid.cfg".text = format.generate "logid.cfg" cfg.settings;
```

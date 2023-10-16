From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] auto-epp: init at 1.2.1
Date: Mon, 16 Oct 2023 17:26:55 +0000
Message-ID: <261378.rc1361021816@nixpkgs.nixlore.dev>
In-Reply-To: <261378.patch.b034425636a7@nixpkgs.nixlore.dev>
References: <261378@nixpkgs.nixlore.dev> <261378.patch.b034425636a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261378#discussion_r1361021816
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/auto-epp.nix b/nixos/modules/services/hardware/auto-epp.nix
> @@ -0,0 +1,59 @@
> [...]
> +        description = lib.mdDoc "energy_performance_preference when on battery";
> +      };
> +
> +     acState= mkOption {
> +        type = types.str;
> +        default = "balance_performance";
> +        description = lib.mdDoc "energy_performance_preference when plugged in";
> +      };

Although there are just 2 settings at the moment, I'd still recommend following RFC 42 with `format = pkgs.formats.ini { };`

```suggestion
      settings = types.submodule {
        freeformType = format.type;
        options = {
          settings = {
            epp_state_for_AC = mkOption {
              type = types.str;
              default = "power";
              description = lib.mdDoc ''
                energy_performance_preference when on battery

								::: {.note}
								See available epp states by running:
								{command}`cat /sys/devices/system/cpu/cpu0/cpufreq/energy_performance_available_preferences`
								:::
              '';
            };

            epp_state_for_BAT = mkOption {
              type = types.str;
              default = "balance_performance";
              description = lib.mdDoc ''
                `energy_performance_preference` when plugged in

								::: {.note}
								See available epp states by running:
								{command}`cat /sys/devices/system/cpu/cpu0/cpufreq/energy_performance_available_preferences`
								:::
              '';
            };
          };
        };
      };
```

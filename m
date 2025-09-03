From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] intel-npu-driver: init at 1.26.0
Date: Wed, 03 Sep 2025 14:11:51 +0000
Message-ID: <382756.rc2319117709@nixpkgs.nixlore.dev>
In-Reply-To: <382756.patch.9486d5ee384e@nixpkgs.nixlore.dev>
References: <382756@nixpkgs.nixlore.dev> <382756.patch.9486d5ee384e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382756#discussion_r2319117709
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/cpu/intel-npu.nix b/nixos/modules/hardware/cpu/intel-npu.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +    hardware.firmware = [ pkgs.intel-npu-driver.firmware ];
> +    hardware.graphics.extraPackages = [ pkgs.intel-npu-driver ];
> +    environment.systemPackages = [
> +      pkgs.intel-npu-driver.validation
> +      pkgs.level-zero
> +    ];
> +  };

```suggestion
  config = lib.mkIf cfg.enable {
    environment.systemPackages = [
      pkgs.intel-npu-driver.validation
      pkgs.level-zero
    ];

    hardware ={
      firmware = [ pkgs.intel-npu-driver.firmware ];
      graphics = {
        enable = true;
        extraPackages = [ pkgs.intel-npu-driver ];
      }:
    };
  };
```

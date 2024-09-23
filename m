From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pid-fan-controller: init at 0.1.1, nixos/pid-fan-controller: init
Date: Mon, 23 Sep 2024 02:29:20 +0000
Message-ID: <336849.rc1770722039@nixpkgs.nixlore.dev>
In-Reply-To: <336849.patch.16ca4e3f447f@nixpkgs.nixlore.dev>
References: <336849@nixpkgs.nixlore.dev> <336849.patch.16ca4e3f447f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336849#discussion_r1770722039
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/pid-fan-controller.nix b/nixos/modules/services/hardware/pid-fan-controller.nix
> @@ -0,0 +1,163 @@
> [...]
> +          If the fans are not to be found in /sys/class/hwmon/hwmon* the corresponding
> +          kernel module (like "nct6775") needs to be added to `boot.kernelModules`.
> +          See: [hwmon](https://www.kernel.org/doc/html/latest/hwmon/index.html)
> +        '';
> +      };
> +      min_pwm = lib.mkOption {
> +        default = 0;
> +        type = lib.types.ints.between 0 255;

```suggestion
        type = lib.types.ints.u8;
```

Please see https://nixos.org/manual/nixos/unstable/#sec-option-types

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] intel-npu-driver: init at 1.26.0
Date: Mon, 03 Mar 2025 22:21:54 +0000
Message-ID: <382756.rc1978326188@nixpkgs.nixlore.dev>
In-Reply-To: <382756.patch.9486d5ee384e@nixpkgs.nixlore.dev>
References: <382756@nixpkgs.nixlore.dev> <382756.patch.9486d5ee384e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382756#discussion_r1978326188
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/cpu/intel-npu.nix b/nixos/modules/hardware/cpu/intel-npu.nix
> @@ -0,0 +1,50 @@
> [...]
> +          The driver to use for the Intel NPU.
> +            - null: Only load the firmware.
> +            - standalone: Use the standalone driver.
> +
> +          For more information, see:
> +          https://github.com/intel/linux-npu-driver/blob/v1.13.0/docs/overview.md
> +        '';
> +      };

IMO if people only want to load the firmware, they can just add ``hardware.firmware = [ pkgs.intel-npu-firmware ];`` to their config. Lets remove this option for now.

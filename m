From: "pseudocc" <pseudocc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] intel-npu-driver: init at 1.26.0
Date: Wed, 05 Mar 2025 10:07:56 +0000
Message-ID: <382756.rc1981088030@nixpkgs.nixlore.dev>
In-Reply-To: <382756.patch.9486d5ee384e@nixpkgs.nixlore.dev>
References: <382756@nixpkgs.nixlore.dev> <382756.patch.9486d5ee384e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382756#discussion_r1981088030
X-GitHub-Login: pseudocc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/cpu/intel-npu.nix b/nixos/modules/hardware/cpu/intel-npu.nix
> @@ -0,0 +1,32 @@
> [...]
> +      {
> +        assertion = config.hardware.graphics.enable;
> +        message = "Intel NPU requires hardware.graphics.enable to be enabled";
> +      }
> +    ];
> +
> +    hardware.firmware = [ pkgs.intel-npu-firmware ];
> +    hardware.graphics.extraPackages = [ pkgs.intel-npu-driver ];

@nmouha with this, user wouldn't need to pass `LD_LIBRARY_PATH` to the `npu-umd-test`.

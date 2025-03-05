From: "nmouha" <nmouha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] intel-npu-driver: init at 1.26.0
Date: Wed, 05 Mar 2025 16:14:15 +0000
Message-ID: <382756.rc1981741456@nixpkgs.nixlore.dev>
In-Reply-To: <382756.rc1981088030@nixpkgs.nixlore.dev>
References: <382756@nixpkgs.nixlore.dev> <382756.rc1981088030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382756#discussion_r1981741456
X-GitHub-Login: nmouha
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

Yes, nobody should be using `LD_LIBRARY_PATH`. I just wanted to point out that the some tests were failing in #348739, but they are now fixed.

Moreover, I'm not suggesting to provide `npu-kmd-test` and `umd-kmd-test` as commands by intel-npu-driver...

I was expecting that these would be [package tests](https://nixos.org/manual/nixpkgs/stable/#ssec-check-phase) (if compiled on a platform where the Intel NPU is available).

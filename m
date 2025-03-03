From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] intel-npu-driver: init at 1.26.0
Date: Mon, 03 Mar 2025 22:22:15 +0000
Message-ID: <382756.rc1978326496@nixpkgs.nixlore.dev>
In-Reply-To: <382756.patch.9486d5ee384e@nixpkgs.nixlore.dev>
References: <382756@nixpkgs.nixlore.dev> <382756.patch.9486d5ee384e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382756#discussion_r1978326496
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/cpu/intel-npu.nix b/nixos/modules/hardware/cpu/intel-npu.nix
> @@ -0,0 +1,50 @@
> [...]
> +        environment.systemPackages = [
> +          pkgs.intel-npu-driver
> +          pkgs.intel-npu-driver.level-zero
> +        ];
> +        environment.sessionVariables.LD_LIBRARY_PATH = [
> +          "${pkgs.intel-npu-driver}/lib"
> +          "${pkgs.intel-npu-driver.level-zero}/lib"
> +        ];

Is this absolutely necessary? LD_LIBRARY_PATH is pretty dirty and can cause all kinds of errors.

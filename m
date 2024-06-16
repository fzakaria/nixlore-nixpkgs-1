From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/amdgpu: init module
Date: Sun, 16 Jun 2024 15:21:55 +0000
Message-ID: <319865.rc1641904350@nixpkgs.nixlore.dev>
In-Reply-To: <319865.rc1641409595@nixpkgs.nixlore.dev>
References: <319865@nixpkgs.nixlore.dev> <319865.rc1641409595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319865#discussion_r1641904350
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/amdgpu.nix b/nixos/modules/services/hardware/amdgpu.nix
> @@ -0,0 +1,42 @@
> [...]
> +      "radeon.si_support=0"
> +      "radeon.cik_support=0"
> +    ];
> +
> +    boot.initrd.kernelModules = lib.optionals cfg.initrd.enable [ "amdgpu" ];
> +
> +    hardware.opengl = lib.mkIf cfg.rocm.enable {
> +      enable = lib.mkDefault true;

`hardware.amdgpu.opencl.enable` seems to be more fitting to what it does.

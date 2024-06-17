From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/amdgpu: init module
Date: Mon, 17 Jun 2024 16:10:37 +0000
Message-ID: <319865.rc1643066564@nixpkgs.nixlore.dev>
In-Reply-To: <319865.rc1643050604@nixpkgs.nixlore.dev>
References: <319865@nixpkgs.nixlore.dev> <319865.rc1643050604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319865#discussion_r1643066564
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/amdgpu.nix b/nixos/modules/services/hardware/amdgpu.nix
> @@ -0,0 +1,44 @@
> [...]
> +      "radeon.cik_support=0"
> +    ];
> +
> +    boot.initrd.kernelModules = lib.optionals cfg.initrd.enable [ "amdgpu" ];
> +
> +    hardware.opengl = lib.mkIf cfg.opencl.enable {
> +      enable = lib.mkDefault true;
> +      driSupport = lib.mkDefault true;

That does not change the fact that `driSupport` is a noop.

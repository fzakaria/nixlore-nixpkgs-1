From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/amdgpu: init module
Date: Sun, 16 Jun 2024 21:21:12 +0000
Message-ID: <319865.rc1641983252@nixpkgs.nixlore.dev>
In-Reply-To: <319865.patch.6a0b6a6b74a7@nixpkgs.nixlore.dev>
References: <319865@nixpkgs.nixlore.dev> <319865.patch.6a0b6a6b74a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319865#discussion_r1641983252
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/amdgpu.nix b/nixos/modules/services/hardware/amdgpu.nix
> @@ -0,0 +1,45 @@
> [...]
> +    boot.kernelParams = lib.optionals cfg.legacySupport.enable [
> +      "amdgpu.si_support=1"
> +      "amdgpu.cik_support=1"
> +      "radeon.si_support=0"
> +      "radeon.cik_support=0"
> +    ];
> +
> +    boot.initrd.kernelModules = lib.optionals cfg.initrd.enable [ "amdgpu" ];

This should probably be optional.

Installing the amdgpu module in the initrd on my laptop causes a noticeable modeset, the TTY to wrap in a weird way and the brightness to jump to 100% which is why I've opted to explicitly not do this.

I know this is an edge-case but removing stuff from lists in a module is really annoying.

It also bloats initrd size quite a bit which some people my have strict restraints on.

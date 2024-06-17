From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/amdgpu: init module
Date: Mon, 17 Jun 2024 01:20:45 +0000
Message-ID: <319865.rc1642047323@nixpkgs.nixlore.dev>
In-Reply-To: <319865.rc1641983252@nixpkgs.nixlore.dev>
References: <319865@nixpkgs.nixlore.dev> <319865.rc1641983252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319865#discussion_r1642047323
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

Apparently, I'm blind.

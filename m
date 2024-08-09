From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/xen: refactor dom0 configuration
Date: Fri, 09 Aug 2024 20:24:02 +0000
Message-ID: <324911.rc1712150502@nixpkgs.nixlore.dev>
In-Reply-To: <324911.patch.9e5f77a3e27f@nixpkgs.nixlore.dev>
References: <324911@nixpkgs.nixlore.dev> <324911.patch.9e5f77a3e27f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324911#discussion_r1712150502
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/xen-dom0.nix b/nixos/modules/virtualisation/xen-dom0.nix
> @@ -1,213 +1,925 @@
> [...]
> +      initrd.kernelModules = [ "xenfs" ];
> 
> -    # The radeonfb kernel module causes the screen to go black as soon
> -    # as it's loaded, so don't load it.
> -    boot.blacklistedKernelModules = [ "radeonfb" ];
> +      # The radeonfb kernel module causes the screen to go black as soon
> +      # as it's loaded, so don't load it.
> +      blacklistedKernelModules = [ "radeonfb" ];

Actually, `radeonfb` is ancient and doesn't support any reasonably modern GPUs, so I'll just drop it from the module entirely. If someone is somehow still using it, they're asking for trouble.

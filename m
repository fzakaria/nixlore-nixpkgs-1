From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/xen: refactor dom0 configuration
Date: Fri, 09 Aug 2024 23:13:57 +0000
Message-ID: <324911.rc1712360499@nixpkgs.nixlore.dev>
In-Reply-To: <324911.patch.9e5f77a3e27f@nixpkgs.nixlore.dev>
References: <324911@nixpkgs.nixlore.dev> <324911.patch.9e5f77a3e27f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324911#discussion_r1712360499
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/xen-dom0.nix b/nixos/modules/virtualisation/xen-dom0.nix
> @@ -1,213 +1,925 @@
> [...]
>        ];
> 
> -    # The xenfs module is needed in system.activationScripts.xen, but
> -    # the modprobe command there fails silently. Include xenfs in the
> -    # initrd as a work around.
> -    boot.initrd.kernelModules = [ "xenfs" ];
> +      # The xenfs module is needed in system.activationScripts.xenfs.
> +      initrd.kernelModules = [ "xenfs" ];

I don't see how a user can misconfigure the kernel modules, except by explicitly overriding the module and removing the Xen modules.

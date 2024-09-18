From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/xen: refactor dom0 configuration
Date: Wed, 18 Sep 2024 19:52:03 +0000
Message-ID: <324911.rc1765627392@nixpkgs.nixlore.dev>
In-Reply-To: <324911.patch.9e5f77a3e27f@nixpkgs.nixlore.dev>
References: <324911@nixpkgs.nixlore.dev> <324911.patch.9e5f77a3e27f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324911#discussion_r1765627392
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/xen-dom0.nix b/nixos/modules/virtualisation/xen-dom0.nix
> @@ -157,354 +285,594 @@ in
> [...]
> -      after = [ "xen-console.service" ];
> -      requires = [ "xen-store.service" ];
> -      serviceConfig.ExecStart = ''
> -        ${cfg.package-qemu}/${cfg.package-qemu.qemu-system-i386} \
> -           -xen-attach -xen-domid 0 -name dom0 -M xenpv \
> -           -nographic -monitor /dev/null -serial /dev/null -parallel /dev/null
> +    system = {
> +      # Mount the /proc/xen pseudo-filesystem if we're not using the systemd stage 1 initrd.

I would prefer to only support systemd stage 1 here, as we plan to make it default in 24.11 and remove the scripted one sometime after. Doesn’t make sense to spend complexity on an implementation that’s on its way out.

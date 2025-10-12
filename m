From: "hehongbo" <hehongbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/xen: init guest-agent module
Date: Sun, 12 Oct 2025 13:55:57 +0000
Message-ID: <341129.rc2424111744@nixpkgs.nixlore.dev>
In-Reply-To: <341129.patch.12797f613455@nixpkgs.nixlore.dev>
References: <341129@nixpkgs.nixlore.dev> <341129.patch.12797f613455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341129#discussion_r2424111744
X-GitHub-Login: hehongbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/xen-domU.nix b/nixos/modules/virtualisation/xen-domU.nix
> @@ -1,23 +1,107 @@
> [...]
> +            "xen-netfront"
> +            "xen-pcifront"
> +            "xen-scsifront"
> +            "xen-balloon"
> +            "xen-hcd"
> +            "xenfs"
> +          ];
> +        };

I got `modprobe: FATAL: Module xen-balloon not found in directory /nix/store/d1kzs7kbph3axdvv9wqvy8hiv6qpkj1i-linux-6.12.51-modules/lib/modules/6.12.51` when building.

I'm confused, moving `xen-balloon` to `boot.kernelModules` would have it built successfully but not loaded according to `lsmod`, and `xen-guest-agent.service` still complains about balloon.

Also, `nixos-generate-config` generates `xen_blkfront` (underscore instead of dash). Should we align?

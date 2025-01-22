From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add Hetzner Cloud image builder
Date: Wed, 22 Jan 2025 07:41:03 +0000
Message-ID: <375551.rc1924833341@nixpkgs.nixlore.dev>
In-Reply-To: <375551.rc1924455517@nixpkgs.nixlore.dev>
References: <375551@nixpkgs.nixlore.dev> <375551.rc1924455517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375551#discussion_r1924833341
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/hcloud-config.nix b/nixos/modules/virtualisation/hcloud-config.nix
> @@ -0,0 +1,131 @@
> [...]
> +    fileSystems."/boot" = lib.mkIf cfg.efi {
> +      device = "/dev/disk/by-label/ESP";
> +      fsType = "vfat";
> +      options = [ "umask=0077" ];
> +    };
> +
> +    boot.loader = {
> +      timeout = 1;

I was following the EC2 config, but it looks like it's just OpenStack and EC2 that do this. I'll remove it.

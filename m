From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/repart-image: init interactive
Date: Wed, 23 Apr 2025 10:15:13 +0000
Message-ID: <351699.rc2055729521@nixpkgs.nixlore.dev>
In-Reply-To: <351699.patch.03024a95c049@nixpkgs.nixlore.dev>
References: <351699@nixpkgs.nixlore.dev> <351699.patch.03024a95c049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351699#discussion_r2055729521
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/image/interactive.nix b/nixos/modules/image/interactive.nix
> @@ -0,0 +1,95 @@
> [...]
> +      message = "You cannot use an interactive repart image with grub.";
> +    }
> +  ];
> +
> +  fileSystems = {
> +    "/" = {
> +      device = "/dev/disk/by-partlabel/${rootPartitionLabel}";
> +      fsType = "ext4";

nit: maybe mkDefault this? repart config below is already generic enough to handle other filesystems well so we could as well spare users a mkForce, i think?

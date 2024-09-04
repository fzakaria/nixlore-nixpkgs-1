From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: support dm-verity
Date: Wed, 04 Sep 2024 16:37:29 +0000
Message-ID: <336983.rc1744107850@nixpkgs.nixlore.dev>
In-Reply-To: <336983.rc1742307523@nixpkgs.nixlore.dev>
References: <336983@nixpkgs.nixlore.dev> <336983.rc1742307523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336983#discussion_r1744107850
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/dm-verity.nix b/nixos/tests/dm-verity.nix
> @@ -0,0 +1,239 @@
> [...]
> +      # TODO(raitobezarius): revisit this when #244907 lands
> +      boot.loader.grub.enable = false;
> +
> +      system.image.id = imageId;
> +      system.image.version = imageVersion;
> +
> +      fileSystems = lib.mkForce { };
> +      virtualisation.fileSystems = lib.mkForce { };

I'm wondering if the default for `boot.systemd.initrd.root` should consider whether `config.filesystems == {}` when determining `fstab` as the default or not. If there's nothing in this attrset, that pretty strongly implied that `fstab` generator which is powered by this config will not work.

I don't think it's that relevant for this PR, but for the glorious future where `dm-verity` is on by default... ❣️

From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: support dm-verity
Date: Tue, 03 Sep 2024 15:52:42 +0000
Message-ID: <336983.rc1742307523@nixpkgs.nixlore.dev>
In-Reply-To: <336983.patch.d0213a75e0ac@nixpkgs.nixlore.dev>
References: <336983@nixpkgs.nixlore.dev> <336983.patch.d0213a75e0ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336983#discussion_r1742307523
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

These settings are pretty close to what I'd assume would imply "custom" or "generator-based". 🤔

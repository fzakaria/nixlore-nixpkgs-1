From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/filesystems: init overlayfs
Date: Wed, 07 Feb 2024 09:47:25 +0000
Message-ID: <286176.rc1481201861@nixpkgs.nixlore.dev>
In-Reply-To: <286176.rc1477417957@nixpkgs.nixlore.dev>
References: <286176@nixpkgs.nixlore.dev> <286176.rc1477417957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286176#discussion_r1481201861
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/overlayfs.nix b/nixos/modules/tasks/filesystems/overlayfs.nix
> @@ -0,0 +1,147 @@
> [...]
> +      };
> +
> +  overlayOpts = { config, ... }: {
> +
> +    options.overlay = {
> +
> +      lowerdir = lib.mkOption {
> +        type = lib.types.nullOr (lib.types.listOf lib.types.path);

That's what I'd suggest, yes.
If you prefer to be extra-careful you may want to use something like `types.strMatching` to make sure that the input looks like a path.

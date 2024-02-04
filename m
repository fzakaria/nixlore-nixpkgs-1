From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/filesystems: init overlayfs
Date: Sun, 04 Feb 2024 18:28:30 +0000
Message-ID: <286176.rc1477417957@nixpkgs.nixlore.dev>
In-Reply-To: <286176.patch.1c1cfa073a80@nixpkgs.nixlore.dev>
References: <286176@nixpkgs.nixlore.dev> <286176.patch.1c1cfa073a80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286176#discussion_r1477417957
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

Two suggestions here:
* perhaps use `nonEmptyListOf`?
* `types.path` happily accepts Nix path literals and this is generally a footgun unless you want to copy something to the store.

From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/filesystems: init overlayfs
Date: Wed, 07 Feb 2024 20:52:20 +0000
Message-ID: <286176.rc1482078920@nixpkgs.nixlore.dev>
In-Reply-To: <286176.rc1477417957@nixpkgs.nixlore.dev>
References: <286176@nixpkgs.nixlore.dev> <286176.rc1477417957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286176#discussion_r1482078920
X-GitHub-Login: nikstur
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

After trying to use `types.str`, I think it's actually not very elegant because then you can't just pass a store path as the lowerdir. You'd have to do `lowerdir = [ "${myDerivation}" ]` instead of  `lowerdir = [ myDerivation ]`. Using a store path as a lowerdir, however, is the most common use case IMO.

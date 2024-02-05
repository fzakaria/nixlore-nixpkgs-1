From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/filesystems: init overlayfs
Date: Mon, 05 Feb 2024 17:23:24 +0000
Message-ID: <286176.rc1478611277@nixpkgs.nixlore.dev>
In-Reply-To: <286176.rc1477288963@nixpkgs.nixlore.dev>
References: <286176@nixpkgs.nixlore.dev> <286176.rc1477288963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286176#discussion_r1478611277
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/overlayfs.nix b/nixos/modules/tasks/filesystems/overlayfs.nix
> @@ -0,0 +1,151 @@
> [...]
> +          # workdir.
> +          after = [ "sysroot.mount" ];
> +          unitConfig = {
> +            DefaultDependencies = false;
> +          };
> +          serviceConfig = {
> +            Type = "oneshot";
> +            ExecStart = "${pkgs.coreutils}/bin/mkdir -p -m 0755 ${toString upperdir} ${toString workdir}";

> I'd say guarding against accidental import-into-store explicitly with toString makes sense

This conversation demonstrates pretty well why I think `types.path` is not a good choice unless you actually want to copy a path to the store.
In other words, the fix here is IMHO to not use `types.path`, but `types.str` instead.

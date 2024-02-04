From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/filesystems: init overlayfs
Date: Sun, 04 Feb 2024 11:31:05 +0000
Message-ID: <286176.rc1477288350@nixpkgs.nixlore.dev>
In-Reply-To: <286176.patch.1c1cfa073a80@nixpkgs.nixlore.dev>
References: <286176@nixpkgs.nixlore.dev> <286176.patch.1c1cfa073a80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286176#discussion_r1477288350
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/overlayfs.nix b/nixos/modules/tasks/filesystems/overlayfs.nix
> @@ -0,0 +1,151 @@
> [...]
> +      workdir = prefix + fs.overlay.workdir;
> +    in
> +    lib.mkIf (fs.overlay.upperdir != null)
> +      {
> +        "${rwName}" = {
> +          # Wait for sysroot to be mounted before creating upperdir and
> +          # workdir.
> +          after = [ "sysroot.mount" ];

This should probably be `RequiresMountsFor=${upperdir} ${workdir}` instead, in case there are intermediate mounts.

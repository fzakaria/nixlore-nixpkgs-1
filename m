From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/filesystems: init overlayfs
Date: Thu, 08 Feb 2024 16:52:14 +0000
Message-ID: <286176.rc1483297081@nixpkgs.nixlore.dev>
In-Reply-To: <286176.rc1477288350@nixpkgs.nixlore.dev>
References: <286176@nixpkgs.nixlore.dev> <286176.rc1477288350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286176#discussion_r1483297081
X-GitHub-Login: lheckemann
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

I suppose the same problem exists for bind mounts, and it's not introduced by this PR, so let's open a new issue for it.

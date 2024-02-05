From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/filesystems: init overlayfs
Date: Mon, 05 Feb 2024 17:18:38 +0000
Message-ID: <286176.rc1478605900@nixpkgs.nixlore.dev>
In-Reply-To: <286176.rc1477288350@nixpkgs.nixlore.dev>
References: <286176@nixpkgs.nixlore.dev> <286176.rc1477288350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286176#discussion_r1478605900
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

Unresolving because this also raises the question of whether the mounts needed for lower/upper dir should also be marked as `neededForBoot` (they probably should, and I'm not sure if the logic involved there is trivial...)

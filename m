From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/filesystems: init overlayfs
Date: Sun, 04 Feb 2024 11:27:47 +0000
Message-ID: <286176.rc1477286251@nixpkgs.nixlore.dev>
In-Reply-To: <286176.patch.1c1cfa073a80@nixpkgs.nixlore.dev>
References: <286176@nixpkgs.nixlore.dev> <286176.patch.1c1cfa073a80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286176#discussion_r1477286251
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/overlayfs.nix b/nixos/modules/tasks/filesystems/overlayfs.nix
> @@ -0,0 +1,151 @@
> [...]
> +  preMountService = _name: fs:
> +    let
> +      rwName = "rw-${utils.escapeSystemdPath fs.mountPoint}";
> +
> +      # The scripted initrd contains some magic to add the prefix to the
> +      # paths just in time, so we don't add it here.
> +      prefix =
> +        if config.boot.initrd.systemd.enable && fs.neededForBoot then

This should be `utils.fsNeededForBoot fs`, because it has implicit checks for things like `/etc`. (Arguably, `fs.neededForBoot` should have that logic included by default but that's not really the point :P)

From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hot-resize: init
Date: Tue, 10 Dec 2024 18:29:51 +0000
Message-ID: <357523.rc1878622657@nixpkgs.nixlore.dev>
In-Reply-To: <357523.patch.63f92758b14a@nixpkgs.nixlore.dev>
References: <357523@nixpkgs.nixlore.dev> <357523.patch.63f92758b14a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357523#discussion_r1878622657
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/hot-resize.nix b/nixos/modules/services/system/hot-resize.nix
> @@ -0,0 +1,84 @@
> [...]
> +      [
> +        pkgs.parted
> +        pkgs.cloud-utils
> +        pkgs.coreutils
> +      ]
> +      ++ lib.optional (cfg.fsType == "ext4") pkgs.e2fsprogs
> +      ++ lib.optional (cfg.fsType == "xfs") pkgs.xfsprogs
> +      ++ lib.optional (cfg.fsType == "btrfs") pkgs.btrfs-progs;

```suggestion
```
Please don't add anything to the system $PATH, especially not another version of `coreutils`. Modify the systemd service's $PATH instead.

From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] bcachefs: update comments, release-notes, only use IFS for bcachefs, update bcachefs-tools and module
Date: Sun, 14 Jan 2024 13:40:13 +0000
Message-ID: <279852.rc1451735907@nixpkgs.nixlore.dev>
In-Reply-To: <279852.rc1446235357@nixpkgs.nixlore.dev>
References: <279852@nixpkgs.nixlore.dev> <279852.rc1446235357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279852#discussion_r1451735907
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/bcachefs.nix b/nixos/modules/tasks/filesystems/bcachefs.nix
> @@ -123,9 +123,14 @@ in
> [...]
> -      # FIXME: Remove this line when the default kernel has bcachefs
> +      # FIXME: Remove this line when the LTS (default) kernel is at least version 6.7
>        boot.kernelPackages = lib.mkDefault pkgs.linuxPackages_latest;
> -      systemd.services = lib.mapAttrs' (mkUnits "") (lib.filterAttrs (n: fs: (fs.fsType == "bcachefs") && (!utils.fsNeededForBoot fs)) config.fileSystems);
> +      services.udev.packages = [ pkgs.bcachefs-tools ];
> +
> +      systemd = {
> +        packages = [ pkgs.bcachefs-tools ];

Not quite sure how fsck binaries are usually detected. Haven't seen this being done in a systemd service yet.

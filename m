From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/profiles/base: support bcachefs
Date: Thu, 20 Mar 2025 09:04:35 +0000
Message-ID: <361461.rc2005107114@nixpkgs.nixlore.dev>
In-Reply-To: <361461.patch.925254918eb2@nixpkgs.nixlore.dev>
References: <361461@nixpkgs.nixlore.dev> <361461.patch.925254918eb2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361461#discussion_r2005107114
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/bcachefs.nix b/nixos/modules/tasks/filesystems/bcachefs.nix
> @@ -136,8 +136,6 @@ in
>        inherit assertions;
>        # needed for systemd-remount-fs
>        system.fsPackages = [ pkgs.bcachefs-tools ];
> -      # FIXME: Remove this line when the LTS (default) kernel is at least version 6.7
> -      boot.kernelPackages = lib.mkDefault pkgs.linuxPackages_latest;

This is going to result in a silent kernel downgrade for current bcachefs users, to a kernel version that has bcachefs bugs that seem to mostly affect Nix users ([e.g.](https://github.com/koverstreet/bcachefs/issues/815)).  bcachefs is currently not at all engaged with the stable kernel process, so unlike virtually every other subsystem, bug fixes won't end up being fixed on the LTS kernel.  With that in mind I'm conflicted about making this change now.

From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/profiles/base: support bcachefs
Date: Thu, 20 Mar 2025 10:15:43 +0000
Message-ID: <361461.rc2005252261@nixpkgs.nixlore.dev>
In-Reply-To: <361461.rc2005107114@nixpkgs.nixlore.dev>
References: <361461@nixpkgs.nixlore.dev> <361461.rc2005107114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361461#discussion_r2005252261
X-GitHub-Login: ElvishJerricco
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

Yea I think if we really want to keep this `linuxPackages_latest` thing, then the compromise we have to make is to not enable `boot.supportedFilesystems.bcachefs` and instead just add `bcachefs-tools` to `systemPackages` in the `base` profile.

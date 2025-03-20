From: "MakiseKurisu" <MakiseKurisu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/profiles/base: support bcachefs
Date: Thu, 20 Mar 2025 12:29:09 +0000
Message-ID: <361461.rc2005530928@nixpkgs.nixlore.dev>
In-Reply-To: <361461.rc2005107114@nixpkgs.nixlore.dev>
References: <361461@nixpkgs.nixlore.dev> <361461.rc2005107114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361461#discussion_r2005530928
X-GitHub-Login: MakiseKurisu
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

I was not aware that bcachefs does not backport bug fixes to LTS. In that case, it is not really feasible to enable bcachefs until ~~we are around the next LTS kernel~~ it is no longer experimental and receives regular backports. I'll abandon this PR for now.

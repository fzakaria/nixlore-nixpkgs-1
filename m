From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd/initrd: add systemd-makefs unconditionally
Date: Tue, 19 Dec 2023 09:08:26 +0000
Message-ID: <275340.rc1431116321@nixpkgs.nixlore.dev>
In-Reply-To: <275340.rc1431090972@nixpkgs.nixlore.dev>
References: <275340@nixpkgs.nixlore.dev> <275340.rc1431090972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275340#discussion_r1431116321
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd/initrd.nix b/nixos/modules/system/boot/systemd/initrd.nix
> @@ -430,7 +428,7 @@ in {
>          "${cfg.package}/lib/systemd/systemd-fsck"
>          "${cfg.package}/lib/systemd/systemd-hibernate-resume"
>          "${cfg.package}/lib/systemd/systemd-journald"
> -        (lib.mkIf needMakefs "${cfg.package}/lib/systemd/systemd-makefs")
> +        "${cfg.package}/lib/systemd/systemd-makefs"

It should be quite easy to add if/once this usecase shows up, not gonna do it in this PR ;-)

From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/filesystems: fix special file-systems for systemd-nspawn
Date: Sun, 24 Aug 2025 09:38:02 +0000
Message-ID: <345899.rc2296589070@nixpkgs.nixlore.dev>
In-Reply-To: <345899.patch.0723718d8ab7@nixpkgs.nixlore.dev>
References: <345899@nixpkgs.nixlore.dev> <345899.patch.0723718d8ab7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345899#discussion_r2296589070
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-container/nixos-container.pl b/pkgs/by-name/ni/nixos-container/nixos-container.pl
> @@ -171,7 +171,7 @@ sub writeNixOSConfig {
>      my $nixosConfig = <<EOF;
>  { config, lib, pkgs, ... }:
> 
> -{ boot.isContainer = true;
> +{ boot.isNspawnContainer = true;

Do we need to worry about existing setups and the files that were already generated in the past here?

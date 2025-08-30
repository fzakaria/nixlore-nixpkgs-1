From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/filesystems: fix special file-systems for systemd-nspawn
Date: Sat, 30 Aug 2025 11:05:01 +0000
Message-ID: <345899.rc2311902200@nixpkgs.nixlore.dev>
In-Reply-To: <345899.rc2296589070@nixpkgs.nixlore.dev>
References: <345899@nixpkgs.nixlore.dev> <345899.rc2296589070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345899#discussion_r2311902200
X-GitHub-Login: Ma27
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

Good point.
There's no reasonable way to do the upgrade IMHO since you'd have to rewrite the config file.

I extended the release-notes accordingly.

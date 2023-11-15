From: "Sohalt" <Sohalt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] fetchFromGitHub add LFS support & Spacenav updates
Date: Wed, 15 Nov 2023 12:19:30 +0000
Message-ID: <263120.rc1394124811@nixpkgs.nixlore.dev>
In-Reply-To: <263120.rc1390487952@nixpkgs.nixlore.dev>
References: <263120@nixpkgs.nixlore.dev> <263120.rc1390487952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263120#discussion_r1394124811
X-GitHub-Login: Sohalt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/spacenavd.nix b/nixos/modules/services/hardware/spacenavd.nix
> @@ -13,12 +13,14 @@ in {
>    };
>  
>    config = mkIf cfg.enable {
> -    systemd.user.services.spacenavd = {
> +    systemd.user.services.spacenavd = mkIf (!versionAtLeast pkgs.spacenavd.version "1.1") {

The idea is to be able to still use the module with old versions of spacenavd, e.g. if you have an overlay with a custom, patched spacenavd. Might be overkill though.

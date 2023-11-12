From: "jue89" <jue89@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] fetchFromGitHub add LFS support & Spacenav updates
Date: Sun, 12 Nov 2023 21:42:09 +0000
Message-ID: <263120.rc1390487952@nixpkgs.nixlore.dev>
In-Reply-To: <263120.patch.896663ce9685@nixpkgs.nixlore.dev>
References: <263120@nixpkgs.nixlore.dev> <263120.patch.896663ce9685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263120#discussion_r1390487952
X-GitHub-Login: jue89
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

I'm not a NixOS expert, but when you update `pkgs.spacenavd` you could skip this fallback. Or what's the idea behind this fallback?

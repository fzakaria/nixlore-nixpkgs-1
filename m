From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/plasma6: don't add kio's KCMs to systemsettings
Date: Sun, 07 Apr 2024 16:18:35 +0000
Message-ID: <300241.rc1555004779@nixpkgs.nixlore.dev>
In-Reply-To: <300241.rc1554819461@nixpkgs.nixlore.dev>
References: <300241@nixpkgs.nixlore.dev> <300241.rc1554819461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300241#discussion_r1555004779
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktop-managers/plasma6.nix b/nixos/modules/services/desktop-managers/plasma6.nix
> @@ -170,7 +170,7 @@ in {
>          breeze.qt5
>          plasma-integration.qt5
>          pkgs.plasma5Packages.kwayland-integration
> -        pkgs.plasma5Packages.kio
> +        (pkgs.plasma5Packages.kio.override { withoutKcms = true; })

changed that

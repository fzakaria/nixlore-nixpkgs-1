From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/plasma6: don't add kio's KCMs to systemsettings
Date: Sun, 07 Apr 2024 05:33:47 +0000
Message-ID: <300241.rc1554819461@nixpkgs.nixlore.dev>
In-Reply-To: <300241.patch.15f795e391c7@nixpkgs.nixlore.dev>
References: <300241@nixpkgs.nixlore.dev> <300241.patch.15f795e391c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300241#discussion_r1554819461
X-GitHub-Login: K900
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

Maybe we should flip the flag here? I think nixpkgs generally tends to prefer `withFoo` options to `withoutFoo`.

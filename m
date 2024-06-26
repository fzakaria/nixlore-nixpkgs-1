From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pixivfe: init
Date: Wed, 26 Jun 2024 22:36:29 +0000
Message-ID: <308720.rc1655594383@nixpkgs.nixlore.dev>
In-Reply-To: <308720.rc1642934124@nixpkgs.nixlore.dev>
References: <308720@nixpkgs.nixlore.dev> <308720.rc1642934124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308720#discussion_r1655594383
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/pixivfe.nix b/nixos/modules/services/web-apps/pixivfe.nix
> @@ -0,0 +1,124 @@
> [...]
> +    enable = lib.mkEnableOption "PixivFE, a privacy respecting frontend for Pixiv";
> +
> +    package = lib.mkPackageOption pkgs "pixivfe" { };
> +
> +    openFirewall = lib.mkEnableOption "open ports in the firewall needed for the daemon to function";
> +
> +    settings = lib.mkOption {
> +      type = lib.types.nullOr (lib.types.attrsOf lib.types.anything);

we want to use a submodule with the freeformType like eg https://github.com/NixOS/nixpkgs/blob/nixos-unstable/nixos/modules/config/nix.nix#L180-L184 or https://github.com/NixOS/nixpkgs/commit/a37768ae9851b54f77e55501360dc6720dea6f87

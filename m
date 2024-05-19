From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/netbird: harden and extend options
Date: Sun, 19 May 2024 23:30:48 +0000
Message-ID: <287236.rc1606124047@nixpkgs.nixlore.dev>
In-Reply-To: <287236.rc1605619805@nixpkgs.nixlore.dev>
References: <287236@nixpkgs.nixlore.dev> <287236.rc1605619805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287236#discussion_r1606124047
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/netbird.nix b/nixos/modules/services/networking/netbird.nix
> @@ -1,171 +1,513 @@
> [...]
> +      '';
> +    };
>      package = mkPackageOption pkgs "netbird" { };
>  
> -    tunnels = mkOption {
> +    ui.enable = mkOption {
> +      type = bool;
> +      default = config.services.xserver.displayManager.sessionPackages != [ ];

On my configuration the sessionPackages are empty because I use startx and no display manager. So maybe we can use ` || config.services.xserver.enable` as an additional clause?

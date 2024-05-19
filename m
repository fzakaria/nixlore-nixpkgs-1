From: "nazarewk" <nazarewk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/netbird: harden and extend options
Date: Sun, 19 May 2024 18:55:46 +0000
Message-ID: <287236.rc1606085206@nixpkgs.nixlore.dev>
In-Reply-To: <287236.rc1605619805@nixpkgs.nixlore.dev>
References: <287236@nixpkgs.nixlore.dev> <287236.rc1605619805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287236#discussion_r1606085206
X-GitHub-Login: nazarewk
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

yeah, I just realized the source of my month-long errors about using renamed option.
checking for `sessionPackages` makes more sense because those can also contain Wayland sessions, not just X sessions. I did not find a better way to check whether we want UI at build time.

From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/netbird: harden and extend options
Date: Fri, 17 May 2024 23:58:19 +0000
Message-ID: <287236.rc1605619805@nixpkgs.nixlore.dev>
In-Reply-To: <287236.patch.57cad5cb7274@nixpkgs.nixlore.dev>
References: <287236@nixpkgs.nixlore.dev> <287236.patch.57cad5cb7274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287236#discussion_r1605619805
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

Is there any rationale for using `config.services.xserver.displayManager.sessionPackages != [ ]` over `config.services.xserver.enable`?

If yes, note that `config.services.xserver.displayManager.sessionPackages` has been renamed to `config.services.displayManager.sessionPackages`

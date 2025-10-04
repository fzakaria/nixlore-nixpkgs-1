From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mbpfan: refactor
Date: Sat, 04 Oct 2025 13:27:37 +0000
Message-ID: <370207.rc2403974471@nixpkgs.nixlore.dev>
In-Reply-To: <370207.patch.0f24eeac44b3@nixpkgs.nixlore.dev>
References: <370207@nixpkgs.nixlore.dev> <370207.patch.0f24eeac44b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370207#discussion_r2403974471
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/mbpfan.nix b/nixos/modules/services/misc/mbpfan.nix
> @@ -12,89 +13,49 @@ let
> [...]
> -      type = lib.types.bool;
> -      default = false;
> -      description = "If true, sets the log level to verbose.";
> -    };
> +  options.services.mbpfan.enable = lib.mkEnableOption "mbpfan, fan controller daemon for Apple Macs and MacBooks";
> +  options.services.mbpfan.verbose = lib.mkEnableOption "verbose log level";
> +  options.services.mbpfan.quiet = lib.mkEnableOption "less aggressive default fan speeds";
> +  options.services.mbpfan.package = lib.mkPackageOption pkgs "mbpfan" { };

Previous one was better:

There is no need to write `options.services.mbpfan` multiple times.

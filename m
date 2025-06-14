From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/dwm-status: use structured RFC42 style settings
Date: Sat, 14 Jun 2025 10:10:44 +0000
Message-ID: <416212.rc2146807752@nixpkgs.nixlore.dev>
In-Reply-To: <416212.rc2146440918@nixpkgs.nixlore.dev>
References: <416212@nixpkgs.nixlore.dev> <416212.rc2146440918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416212#discussion_r2146807752
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/dwm-status.nix b/nixos/modules/services/misc/dwm-status.nix
> @@ -30,27 +26,12 @@ in
> [...]
> -        '';
> -      };
> -
> -      extraConfig = lib.mkOption {
> -        type = lib.types.lines;
> -        default = "";
> +      settings = lib.mkOption {
> +        inherit (format) type;

Not necessary, see the Starship module. Freeform submodules are only used when you need to declare some specific settings

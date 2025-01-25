From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lxqt: refactor to work with x11 and wayland sessions
Date: Sat, 25 Jan 2025 16:49:21 +0000
Message-ID: <354883.rc1929574346@nixpkgs.nixlore.dev>
In-Reply-To: <354883.patch.df725929dbf3@nixpkgs.nixlore.dev>
References: <354883@nixpkgs.nixlore.dev> <354883.patch.df725929dbf3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354883#discussion_r1929574346
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/lxqt.nix b/nixos/modules/services/x11/desktop-managers/lxqt.nix
> @@ -15,25 +14,43 @@ in
> [...]
> +    services.xserver.desktopManager.lxqt.iconThemePackage =
> +      lib.mkPackageOption pkgs [ "kdePackages" "breeze-icons" ] { } // {
> +        description = "The package that provides a default icon theme.";
> +      };
> +
> +    services.xserver.desktopManager.lxqt.extraPackages = lib.mkOption {
> +      type = with lib.types; listOf package;
> +      default = with pkgs; [ openbox lxqt.obconf-qt ];

I am not sure if this is a good design, people will be suprised that openbox is gone as soon as they set `extraPackages` themselves :thinking:

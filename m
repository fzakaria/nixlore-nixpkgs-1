From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/hyprlock, nixos/hypridle: init module
Date: Mon, 27 May 2024 12:16:31 +0000
Message-ID: <315040.rc1615973890@nixpkgs.nixlore.dev>
In-Reply-To: <315040.rc1615765727@nixpkgs.nixlore.dev>
References: <315040@nixpkgs.nixlore.dev> <315040.rc1615765727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315040#discussion_r1615973890
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/wayland/hyprlock.nix b/nixos/modules/programs/wayland/hyprlock.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  config = lib.mkIf cfg.enable {
> +    environment.systemPackages = [
> +      cfg.package
> +      cfg.hypridlePackage
> +    ];
> +
> +    # Hyprlock needs Hypridle systemd service to be running to detect idle time

Done, moved hypridle service to a `services.hypridle` module.

For now, `programs.hyprlock` enables `services.hypridle`.

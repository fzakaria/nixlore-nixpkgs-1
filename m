From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/cosmic-greeter: init; nixos/cosmic: init
Date: Fri, 28 Mar 2025 18:45:50 +0000
Message-ID: <392837.rc2019166996@nixpkgs.nixlore.dev>
In-Reply-To: <392837.patch.14d55c19b584@nixpkgs.nixlore.dev>
References: <392837@nixpkgs.nixlore.dev> <392837.patch.14d55c19b584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392837#discussion_r2019166996
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktop-managers/cosmic.nix b/nixos/modules/services/desktop-managers/cosmic.nix
> @@ -0,0 +1,174 @@
> [...]
> +    services.gnome.gnome-keyring.enable = lib.mkDefault true;
> +    services.gvfs.enable = lib.mkDefault true;
> +    services.pipewire.alsa.enable = lib.mkDefault true;
> +    services.pipewire.enable = lib.mkDefault true;
> +    services.pipewire.pulse.enable = lib.mkDefault true;
> +    services.power-profiles-daemon.enable = lib.mkDefault (
> +      !config.hardware.system76.power-daemon.enable
> +    );

A lot of these options are already enabled in [`graphical-desktop.nix`](https://github.com/NixOS/nixpkgs/blob/4833ad9713a130c7892c2575a4883ec4fd2c613e/nixos/modules/services/misc/graphical-desktop.nix). Just enable the `services.graphical-desktop.enable` option and remove the duplicates here.

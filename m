From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/cosmic-greeter: init; nixos/cosmic: init
Date: Sat, 29 Mar 2025 03:52:43 +0000
Message-ID: <392837.rc2019692504@nixpkgs.nixlore.dev>
In-Reply-To: <392837.rc2019166996@nixpkgs.nixlore.dev>
References: <392837@nixpkgs.nixlore.dev> <392837.rc2019166996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392837#discussion_r2019692504
X-GitHub-Login: Aleksanaa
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

Yes, this is very helpful for keeping the functionality of each desktop environment unified, as well as protecting some other module assumptions.

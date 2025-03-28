From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/cosmic-greeter: init; nixos/cosmic: init
Date: Fri, 28 Mar 2025 21:18:10 +0000
Message-ID: <392837.rc2019399480@nixpkgs.nixlore.dev>
In-Reply-To: <392837.rc2019166996@nixpkgs.nixlore.dev>
References: <392837@nixpkgs.nixlore.dev> <392837.rc2019166996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392837#discussion_r2019399480
X-GitHub-Login: HeitorAugustoLN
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

Don't really agree with this one, I'd prefer to keep as is instead.

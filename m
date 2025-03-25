From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/cosmic-greeter: init; nixos/cosmic: init
Date: Tue, 25 Mar 2025 19:58:58 +0000
Message-ID: <392837.rc2012848502@nixpkgs.nixlore.dev>
In-Reply-To: <392837.rc2012650691@nixpkgs.nixlore.dev>
References: <392837@nixpkgs.nixlore.dev> <392837.rc2012650691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392837#discussion_r2012848502
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktop-managers/cosmic.nix b/nixos/modules/services/desktop-managers/cosmic.nix
> @@ -0,0 +1,173 @@
> [...]
> +        alsa-utils
> +        cosmic-applets
> +        cosmic-applibrary
> +        cosmic-bg
> +        (cosmic-comp.override { useXWayland = cfg.xwayland.enable; })
> +        cosmic-edit
> +        cosmic-files
> +        (config.services.displayManager.cosmic-greeter.package)

No, cosmic module needs cosmic-greeter package for screen locking, and not necessarily the user will use cosmic-greeter as the display manager. That is why it is there

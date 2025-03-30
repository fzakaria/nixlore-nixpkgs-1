From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/cosmic-greeter: init; nixos/cosmic: init
Date: Sun, 30 Mar 2025 13:58:42 +0000
Message-ID: <392837.rc2020166324@nixpkgs.nixlore.dev>
In-Reply-To: <392837.rc2020164143@nixpkgs.nixlore.dev>
References: <392837@nixpkgs.nixlore.dev> <392837.rc2020164143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392837#discussion_r2020166324
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktop-managers/cosmic.nix b/nixos/modules/services/desktop-managers/cosmic.nix
> @@ -0,0 +1,169 @@
> [...]
> +    security.polkit.enable = true;
> +    security.rtkit.enable = true;
> +    services.accounts-daemon.enable = true;
> +    services.displayManager.sessionPackages = [ pkgs.cosmic-session ];
> +    services.libinput.enable = true;
> +    services.upower.enable = true;
> +    # Setup PAM authentication for the `cosmic-greeter` user
> +    security.pam.services.cosmic-greeter = { };

Needed for screen locking (https://github.com/NixOS/nixpkgs/pull/392837#discussion_r2012693909)

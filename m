From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/installer: ship the minimal ISO with networkmanager
Date: Sun, 29 Jun 2025 20:03:05 +0000
Message-ID: <421082.rc2173896982@nixpkgs.nixlore.dev>
In-Reply-To: <421082@nixpkgs.nixlore.dev>
References: <421082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421082#discussion_r2173896982
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/cd-dvd/installation-cd-base.nix b/nixos/modules/installer/cd-dvd/installation-cd-base.nix
> @@ -52,5 +52,13 @@
> [...]
>  
> +  # Provide networkmanager for easy network configuration.
> +  networking.networkmanager = {
> +    enable = true;
> +    # Ship without the VPN plugins
> +    enableDefaultPlugins = false;
> +  };
> +  networking.wireless.enable = lib.mkImageMediaOverride false;

What’s turning this on for us to need to disable it?

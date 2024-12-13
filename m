From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/alsa: rebirth from the ashes
Date: Fri, 13 Dec 2024 12:36:24 +0000
Message-ID: <337345.rc1883876243@nixpkgs.nixlore.dev>
In-Reply-To: <337345.rc1877922919@nixpkgs.nixlore.dev>
References: <337345@nixpkgs.nixlore.dev> <337345.rc1877922919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337345#discussion_r1883876243
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/alsa.nix b/nixos/modules/services/audio/alsa.nix
> @@ -1,38 +1,439 @@
> [...]
> +    # Set default PCM devices
> +    environment.sessionVariables = defaultDeviceVars;
> +    systemd.globalEnvironment = defaultDeviceVars;
> +
> +    environment.etc."asound.conf".text = cfg.config;
> +
> +    boot.kernelModules =
> +      [ ]

It's a pretty standard trick to keep the entries aligned and the diff small.

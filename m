From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pipewire: add pipewire config
Date: Sun, 17 Dec 2023 10:18:47 +0000
Message-ID: <272534.rc1429114727@nixpkgs.nixlore.dev>
In-Reply-To: <272534.rc1428823982@nixpkgs.nixlore.dev>
References: <272534@nixpkgs.nixlore.dev> <272534.rc1428823982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272534#discussion_r1429114727
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/pipewire/pipewire.nix b/nixos/modules/services/desktops/pipewire/pipewire.nix
> @@ -133,26 +239,35 @@ in {
> [...]
> +        source = "${cfg.package}/share/alsa/alsa.conf.d/50-pipewire.conf";
> +      };
> +
> +      "alsa/conf.d/99-pipewire-default.conf" = mkIf cfg.alsa.enable {
> +        source = "${cfg.package}/share/alsa/alsa.conf.d/99-pipewire-default.conf";
> +      };
> +    }
> +    // concatMapAttrs (name: value: { "pipewire/pipewire.conf.d/${name}.conf".source = json.generate "${name}" value;}) cfg.extraConfig.pipewire

Yes

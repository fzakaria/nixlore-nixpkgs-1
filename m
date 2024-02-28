From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/pipewire: add configPackages options
Date: Wed, 28 Feb 2024 13:13:33 +0000
Message-ID: <282377.rc1505945579@nixpkgs.nixlore.dev>
In-Reply-To: <282377.patch.e722c5616095@nixpkgs.nixlore.dev>
References: <282377@nixpkgs.nixlore.dev> <282377.patch.e722c5616095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282377#discussion_r1505945579
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/pipewire/wireplumber.nix b/nixos/modules/services/desktops/pipewire/wireplumber.nix
> @@ -14,60 +14,111 @@ in
> [...]
> +      pwNotForAudioConfigPkg = pkgs.writeTextDir "share/wireplumber/main.lua.d/80-pw-not-for-audio.lua" ''
> +        -- PipeWire is not used for audio, so prevent it from grabbing audio devices
>          alsa_monitor.enable = function() end
>        '';
> -    };
> -    environment.etc."wireplumber/main.lua.d/80-systemwide.lua" = lib.mkIf config.services.pipewire.systemWide {
> -      text = ''
> +      systemwideConfigPkg = pkgs.writeTextDir "wireplumber/main.lua.d/80-systemwide.lua" ''

The paths are wrong here.

From: "hcsch" <hcsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/pipewire: add configPackages options
Date: Wed, 28 Feb 2024 13:47:31 +0000
Message-ID: <282377.rc1505992554@nixpkgs.nixlore.dev>
In-Reply-To: <282377.rc1505945579@nixpkgs.nixlore.dev>
References: <282377@nixpkgs.nixlore.dev> <282377.rc1505945579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282377#discussion_r1505992554
X-GitHub-Login: hcsch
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

Ah frigg. This really did end up a bit messier than it had to be, sorry. ~~I'll create a follow up PR as soon as I can today~~ _I see there's #292090 already_

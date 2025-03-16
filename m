From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pulsemeeter: init at 1.2.14
Date: Sun, 16 Mar 2025 16:26:48 +0000
Message-ID: <389441.rc1997656086@nixpkgs.nixlore.dev>
In-Reply-To: <389441.patch.3e9bf474d456@nixpkgs.nixlore.dev>
References: <389441@nixpkgs.nixlore.dev> <389441.patch.3e9bf474d456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389441#discussion_r1997656086
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pu/pulsemeeter/package.nix b/pkgs/by-name/pu/pulsemeeter/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +    libpulseaudio
> +  ];
> +
> +  dependencies = with python3.pkgs; [
> +    pulsectl
> +    pygobject3
> +  ];
> +

The package has several optional dependencies. Either include them by default or put them in `optional-dependencies`.

> These dependencies are optional and will enable new features in the application

> [noise-suppression-for-voice](https://github.com/werman/noise-suppression-for-voice) for noise reduction
> [swh-plugins](https://github.com/swh/ladspa) for equalizers (apt/dnf/pacman packages available)
> [pulse-vumeter](https://github.com/theRealCarneiro/pulse-vumeter) for volume level information

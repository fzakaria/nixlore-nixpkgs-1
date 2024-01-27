From: "L-as" <L-as@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.PortMidi: more generic fix for ALSA plugin load path issue
Date: Sat, 27 Jan 2024 11:59:50 +0000
Message-ID: <279041.rc1468449671@nixpkgs.nixlore.dev>
In-Reply-To: <279041.patch.5d61c3044ab7@nixpkgs.nixlore.dev>
References: <279041@nixpkgs.nixlore.dev> <279041.patch.5d61c3044ab7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279041#discussion_r1468449671
X-GitHub-Login: L-as
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1322,14 +1322,12 @@ self: super: {
> [...]
> -    patches = (drv.patches or []) ++ [ ./patches/portmidi-alsa-plugins.patch ];
> -    postPatch = (drv.postPatch or "") + ''
> -      substituteInPlace portmidi/pm_linux/pmlinuxalsa.c \
> -        --replace @alsa_plugin_dir@ "${pkgs.alsa-plugins}/lib/alsa-lib"
> -    '';
> +    librarySystemDepends = [
> +      pkgs.alsa-lib-with-plugins
> +    ] ++ (lib.remove pkgs.alsa-lib drv.librarySystemDepends);

Why remove `drv.librarySystemDepends` from `pkgs.alsa-lib`?

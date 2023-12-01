From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Remove GTK2 from a typical plasma installation
Date: Fri, 01 Dec 2023 01:08:00 +0000
Message-ID: <270266.rc1411485451@nixpkgs.nixlore.dev>
In-Reply-To: <270266.rc1405500621@nixpkgs.nixlore.dev>
References: <270266@nixpkgs.nixlore.dev> <270266.rc1405500621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270266#discussion_r1411485451
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/calf/default.nix b/pkgs/applications/audio/calf/default.nix
> @@ -16,8 +16,12 @@ stdenv.mkDerivation rec {
> [...]
> -    cairo expat fftwSinglePrec fluidsynth glib gtk2 libjack2 ladspaH
> -    libglade lv2
> +    expat fftwSinglePrec fluidsynth glib libjack2 ladspaH lv2
> +  ];
> +
> +  configureFlags = [
> +    # depends on gtk2
> +    "--without-gui"

easyeffects useses some library part of this in a dependency of a dependency. Maybe there splitting the GUI and lib would already help.

From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Remove GTK2 from a typical plasma installation
Date: Sun, 26 Nov 2023 23:27:15 +0000
Message-ID: <270266.rc1405507879@nixpkgs.nixlore.dev>
In-Reply-To: <270266.rc1405500621@nixpkgs.nixlore.dev>
References: <270266@nixpkgs.nixlore.dev> <270266.rc1405500621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270266#discussion_r1405507879
X-GitHub-Login: jtojnar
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

It [does not look like GTK 3 is supported](https://github.com/calf-studio-gear/calf/blob/c41d8c0d033d886df3de8d419edfd1c2a942170f/configure.ac#L102-L105) by calf. [Last time](https://github.com/NixOS/nixpkgs/pull/159875#issuecomment-1038384634) I checked, the LV2 plug-in ecosystem was pretty averse to GTK 3 migration because it cannot run alongside GTK 2 so all plug-ins would need to be ported at the same time.

From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Remove GTK2 from a typical plasma installation
Date: Sun, 26 Nov 2023 22:59:42 +0000
Message-ID: <270266.rc1405503519@nixpkgs.nixlore.dev>
In-Reply-To: <270266.rc1405500621@nixpkgs.nixlore.dev>
References: <270266@nixpkgs.nixlore.dev> <270266.rc1405500621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270266#discussion_r1405503519
X-GitHub-Login: alyssais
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

Yeah.  If you can make it work with GTK3 (which I think should be possible) then I'm all for it, but otherwise this would break things.

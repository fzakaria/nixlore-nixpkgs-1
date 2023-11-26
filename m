From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Remove GTK2 from a typical plasma installation
Date: Sun, 26 Nov 2023 22:45:35 +0000
Message-ID: <270266.rc1405500621@nixpkgs.nixlore.dev>
In-Reply-To: <270266@nixpkgs.nixlore.dev>
References: <270266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270266#discussion_r1405500621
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

Looks like the GTK2 GUI might be used by some people? @alyssais recently [pushed a fix](https://github.com/NixOS/nixpkgs/commit/92fb22dc0ac91ece2232f7205217bad187a921d4) for Carla.

Trying

```bash
env LV2_PATH=$(nix-build -A calf)/lib/lv2 $(nix-build -A carla)/bin/carla
```

with and without:

![Carla with Calf plug-in with GUI](https://github.com/NixOS/nixpkgs/assets/705123/e30d3705-b3d0-4636-9f3c-22919c7facd3)

![Carla with Calf plug-in without GUI](https://github.com/NixOS/nixpkgs/assets/705123/26bbc4b7-aa8b-4e35-a5e0-83bfa7fd5b04)

From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/cosmic-greeter: allow users to set a custom background
Date: Thu, 01 May 2025 19:11:58 +0000
Message-ID: <403219.c2845537977@nixpkgs.nixlore.dev>
In-Reply-To: <403219@nixpkgs.nixlore.dev>
References: <403219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/403219#issuecomment-2845537977
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > All cosmic-greeter settings are taken from the current selected user
> 
> Right, so kind of like Windows where it changes login page wallpaper depending on the selected user?

Yeah, this includes the wallpaper, theme, etc.

> 
> Would love a guide on how to do this declaratively (using home manager) or perhaps put some files in some places.
> 
> I am using Hyprland and just want the greeter to have a background. I am not sure if I should use the cosmic-manager. (Your flake)

`cosmic-manager` will make it easier to configure, and will generate most of the boilerplate you'd need. But you can also do it manually with home-manager by doing:

```nix
{
  xdg.configFile."cosmic/com.system76.CosmicBackground/v1/all".text = ''
    (
      filter_by_theme: false,
      filter_method: Lanczos,
      output: "all",
      rotation_frequency: 300,
      sampling_method: Alphanumeric,
      scaling_mode: Zoom,
      source: Path("/path/to/file"),
    )
  '';

  xdg.configFile."cosmic/com.system76.CosmicBackground/v1/same-on-all".text = "true";
}
```

or output-specific (check for `outputs.ron` in `$XDG_STATE_HOME/cosmic-comp`)

```nix
{
  xdg.configFile."cosmic/com.system76.CosmicBackground/v1/output.HDMI-A-1".text = ''
    (
      filter_by_theme: false,
      filter_method: Lanczos,
      output: "HDMI-A-1",
      rotation_frequency: 300,
      sampling_method: Alphanumeric,
      scaling_mode: Zoom,
      source: Path("/path/to/file"),
    )
  '';

  xdg.configFile."cosmic/com.system76.CosmicBackground/v1/same-on-all".text = "false";
  xdg.configFile."cosmic/com.system76.CosmicBackground/v1/backgrounds".text = "[ \"HDMI-A-1\" ]";
}
```

If it won't be automatically generated as you are not using COSMIC, you might also need to write a state file containing a list with a tuple of each output with its respective wallpaper in `~/.local/state/cosmic/com.system76.CosmicBackground/v1/wallpapers`:

```ron
[
    ("HDMI-A-1", Path("/nix/store/iy6yzd8bybnf5yxad3h1md9gcyfqryd8-source/wallpapers/desktop/by-theme/catppuccin/mocha/digital-art/eclipse.png")),
]
```

If using `cosmic-manager`, you would only need to define the wallpaper settings, for example:

```nix
{ cosmicLib, ... }:
let
  inherit (cosmicLib.cosmic) mkRON;
in
{
  wayland.desktopManager.cosmic = {
    enable = true;

    wallpapers = [
      {
        filter_by_theme = false;
        filter_method = mkRON "enum" "Lanczos";
        output = "HDMI-A-1";
        rotation_frequency = 300;
        sampling_method = mkRON "enum" "Alphanumeric";
        scaling_mode = mkRON "enum" "Zoom";
  
  
        source = mkRON "enum" {
          variant = "Path";
          value = [ "/path/to/file" ];
        };
      }
    ];
  };
}

From: "malikwirin" <malikwirin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wofi: emojis not visible
Date: Mon, 28 Apr 2025 18:49:24 +0000
Message-ID: <401056.c2836186254@nixpkgs.nixlore.dev>
In-Reply-To: <401056@nixpkgs.nixlore.dev>
References: <401056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/401056#issuecomment-2836186254
X-GitHub-Login: malikwirin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Most likely this:
> 
> [nixpkgs/nixos/modules/services/misc/graphical-desktop.nix](https://github.com/NixOS/nixpkgs/blob/5ab83bd9d4408d626fc582e00e61b8bac7e19bf6/nixos/modules/services/misc/graphical-desktop.nix#L50)
> 
> Line 50 in [5ab83bd](/NixOS/nixpkgs/commit/5ab83bd9d4408d626fc582e00e61b8bac7e19bf6)
> 
>  fonts.enableDefaultPackages = lib.mkDefault true; 
> And cacheDir option.

I reduced the additional configuration that fixes this issue to this:
```nix
fonts.fontconfig = {
    subpixel.rgba = "rgb"; # Subpixel rendering
    useEmbeddedBitmaps = true; # for better rendering of Calibri like fonts
    cache32Bit = true;
  };
```

My other font configuration is just this:
```nix
    stylix.fonts = {
      monospace = {
        package = pkgs.nerdfonts.override { fonts = [ "JetBrainsMono" ]; };
        name = "JetBrainsMono Nerd Font Mono";
      };
      sansSerif = {
        package = pkgs.dejavu_fonts;
        name = "DejaVu Sans";
      };
      serif = {
        package = pkgs.dejavu_fonts;
        name = "DejaVu Serif";
      };
      sizes = {
        terminal = 19;
      };
      emoji = {
        name = "Noto Color Emoji";
        package = pkgs.noto-fonts-color-emoji;
      };
    };
```
I dont see how I could have had this issue

From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] afterglow-cursors-recolored: init at 0-unstable-2023-10-04
Date: Mon, 29 Jan 2024 19:21:33 +0000
Message-ID: <284617.rc1470090080@nixpkgs.nixlore.dev>
In-Reply-To: <284617.patch.819cbc493784@nixpkgs.nixlore.dev>
References: <284617@nixpkgs.nixlore.dev> <284617.patch.819cbc493784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284617#discussion_r1470090080
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/af/afterglow-cursors-recolored/package.nix b/pkgs/by-name/af/afterglow-cursors-recolored/package.nix
> @@ -0,0 +1,161 @@
> [...]
> +  meta = with lib; {
> +    description = "Recolors of the original Afterglow Cursors";
> +    homepage = "https://github.com/TeddyBearKilla/Afterglow-Cursors-Recolored";
> +    maintainers = with maintainers; [ d3vil0p3r ];
> +    platforms = platforms.all;
> +    license = licenses.gpl3Plus;
> +  };
> +}

I think this would be saying the same with a bit less code.

That being said, I'm not convinced this level of granularity is necessary. I can't imagine anyone picking which colors the would like and not for every single kind of theme, for this one single package. It's easier to just install them all, and choose the one you're looking for in whichever theme managing solution you're using.

Unless you have a reason to need this granularity, I'd recommend prioritizing to reduce the code to a minimum, making it easier to maintain. You're the maintainer though, so I think it's up to you.

```suggestion
{ lib
, stdenvNoCC
, fetchFromGitHub
, themeVariants ? []
, catppuccinColorVariants ? []
, draculaColorVariants ? []
, gruvboxColorVariants ? []
, originalColorVariants ? []
}:

let
  pname = "afterglow-cursors-recolored";

  availableThemeVariants = [
    "Catppuccin"
    "Dracula"
    "Gruvbox"
    "Original"
  ];

  availableColorVariants = {
    Catppuccin = [
      "Blue"
      "Flamingo"
      "Green"
      "Macchiato"
      "Maroon"
      "Mauve"
      "Peach"
      "Pink"
      "Red"
      "Rosewater"
      "Sapphire"
      "Sky"
      "Teal"
      "Yellow"
    ];
    Dracula = [
      "Cyan"
      "Green"
      "Orange"
      "Pink"
      "Purple"
      "Red"
      "Teddy"
      "Yellow"
    ];
    Gruvbox = [
      "Aqua"
      "Black"
      "Blue"
      "Gray"
      "Green"
      "Mojas84"
      "Orange"
      "Purple"
      "White"
    ];
    Original = [
      "Blue"
      "Purple"
      "joris"
      "joris2"
      "joris3"
      "joris4"
    ];
  };
in

lib.checkListOfEnum "${pname}: theme variants" availableThemeVariants themeVariants
lib.checkListOfEnum "${pname}: catppuccin color variants" availableColorVariants.Catppuccin catppuccinColorVariants
lib.checkListOfEnum "${pname}: dracula color variants" availableColorVariants.Dracula draculaColorVariants
lib.checkListOfEnum "${pname}: gruvbox color variants" availableColorVariants.Gruvbox  gruvboxColorVariants
lib.checkListOfEnum "${pname}: original color variants" availableColorVariants.Original originalColorVariants

stdenvNoCC.mkDerivation {
  inherit pname;
  version = "unstable-2023-10-04";

  src = fetchFromGitHub {
    owner = "TeddyBearKilla";
    repo = "Afterglow-Cursors-Recolored";
    rev = "940a5d30e52f8c827fa249d2bbcc4af889534888";
    hash = "sha256-GR+d+jrbeIGpqal5krx83PxuQto2PQTO3unQ+jaJf6s=";
  };

  installPhase = let
    dist = {
      Catppuccin = "cat";
      Dracula = "dracula";
      Gruvbox = "gruvbox";
    };
    withAlternate = xs: xs': if xs != [ ] then xs else xs';
    themeVariants' = withAlternate themeVariants availableThemeVariants;
    colorVariants = {
      Catppuccin =  withAlternate catppuccinColorVariants availableColorVariants.Catppuccin;
      Dracula = withAlternate draculaColorVariants availableColorVariants.Dracula;
      Gruvbox = withAlternate gruvboxColorVariants availableColorVariants.Gruvbox;
      Original = withAlternate originalColorVariants availableColorVariants.Original;
    };
  in ''
    runHook preInstall

    ${
      lib.concatMapStringsSep "\n" (theme:
        lib.concatMapStringsSep "\n" (color: ''
          mkdir -p $out/share/icons/Afterglow-Recolored-${theme}-${color}
          cp -rT colors/${theme}/${color}/dist-${lib.optionalString (theme != "Original") (dist.${theme} + "-")}${lib.toLower color} $out/share/icons/Afterglow-Recolored-${theme}-${color}
        '') colorVariants.${theme}
      ) themeVariants'
    }

    runHook postInstall
  '';

  meta = with lib; {
    description = "Recolors of the original Afterglow Cursors";
    homepage = "https://github.com/TeddyBearKilla/Afterglow-Cursors-Recolored";
    maintainers = with maintainers; [ d3vil0p3r ];
    platforms = platforms.all;
    license = licenses.gpl3Plus;
  };
}
```

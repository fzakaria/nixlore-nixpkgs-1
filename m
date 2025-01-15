From: "arminius-smh" <arminius-smh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Module request: adi1090x-plymouth-themes Add option to add images and append script of selected theme.
Date: Wed, 15 Jan 2025 21:53:56 +0000
Message-ID: <363245.c2594016021@nixpkgs.nixlore.dev>
In-Reply-To: <363245@nixpkgs.nixlore.dev>
References: <363245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/363245#issuecomment-2594016021
X-GitHub-Login: arminius-smh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm using an overlay to customize the installPhase, where I follow the install instructions for Display distro logo
```nix
{ pkgs, ... }:
let
  theme = "rings";
in
{
  nixpkgs = {
    overlays = [
      (final: prev: {
        adi1090x-plymouth-themes = prev.adi1090x-plymouth-themes.overrideAttrs (old: {
          installPhase = old.installPhase + ''
            cp ${pkgs.nixos-icons}/share/icons/hicolor/96x96/apps/nix-snowflake.png $out/share/plymouth/themes/${theme}/nixos-logo.png
            echo "
            nixos_image = Image(\"nixos-logo.png\");
            nixos_sprite = Sprite();

            nixos_sprite.SetImage(nixos_image);
            nixos_sprite.SetX(Window.GetX() + (Window.GetWidth() / 2 - nixos_image.GetWidth() / 2)); # Center the image horizontally
            nixos_sprite.SetY(Window.GetHeight() - nixos_image.GetHeight() - 50); # Display just above the bottom of the screen
            " >> $out/share/plymouth/themes/${theme}/${theme}.script
          '';
        });
      })
    ];
  };
}
```
you just need to edit the theme you want to use, as well as change `${pkgs.nixos-icons}/share/icons/hicolor/96x96/apps/nix-snowflake.png` to whatever resolution you prefer for your screen for the nixos logo that's available, or replace it completely to the path for any other image

Making this an option in the package would basically be replacing my text with a variable for the image and the appended text, but I'd say this looks a bit ugly in a package, and I don't know any other package that does something like this, so not sure if this would be wanted in nixpkgs, as this works quite nice with an overlay I think

From: "BlueFox1616" <BlueFox1616@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The pkg whitesur-gtk-theme doesnt work with most apps
Date: Mon, 23 Dec 2024 11:29:07 +0000
Message-ID: <366254.c2559509616@nixpkgs.nixlore.dev>
In-Reply-To: <366254@nixpkgs.nixlore.dev>
References: <366254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/366254#issuecomment-2559509616
X-GitHub-Login: BlueFox1616
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sjhaleprogrammer I added this to my config `{ pkgs, lib, ... }:

{
  gtk = {
    enable = true;

    cursorTheme = {
      name = "WhiteSur";
      package = pkgs.whitesur-cursors;
      size = 32;
    };

    iconTheme = {
      name = "WhiteSur-dark";
      package = pkgs.whitesur-icon-theme;
    };

    theme = {
      name = "WhiteSur-Dark";
    };
  };

  home.activation = {
    installThemes = lib.hm.dag.entryAfter [ "writeBoundary" "installPackages" "git" ] ''
      ${pkgs.git}/bin/git clone https://github.com/vinceliuice/WhiteSur-gtk-theme.git

      theme_dir="$HOME/WhiteSur-gtk-theme"
      install_script="$theme_dir/install.sh"

      if [ -f "$install_script" ]; then
        echo "Attempting to install WhiteSur GTK Theme..."

        chmod +x "$install_script"
        export PATH=${pkgs.sassc}/bin:${pkgs.which}/bin:${pkgs.getent}/bin:${pkgs.util-linux}/bin:${pkgs.glib.dev}/bin:${pkgs.libxml2.bin}/bin:${pkgs.sudo}/bin:$PATH
        cd "$theme_dir"
        ${pkgs.bash}/bin/bash -c "./install.sh -l" 
        rm -rf "$theme_dir"
      else
        echo "Theme installation script not found at $install_script"
      fi
    '';
  };
}
`
but i get this error error: error parsing derivation '/nix/store/76r1s6q1dyb3ha6csar2841x0lhh9szz-dbus-1.drv': error: expected string 'D' no matter what im on gnome btw

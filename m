From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Graphite Theme does not apply in XFCE environment
Date: Sun, 24 Dec 2023 10:07:39 +0000
Message-ID: <276349.c1868480479@nixpkgs.nixlore.dev>
In-Reply-To: <276349@nixpkgs.nixlore.dev>
References: <276349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/276349#issuecomment-1868480479
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you @Aleksanaa . What I'm noting is is that, since I'm using Thunar (XFCE default one) as File Manager, when I configure GTK Graphite theme as:
```nix
{ pkgs, nixpkgs, home-manager, username, ... }:
{

  home-manager.users.${username} = { pkgs, ...}: {
    home.packages = with pkgs; [
      bibata-cursors
    ];
    gtk = {
      enable = true;
      gtk3.extraConfig.gtk-decoration-layout = "menu:";
      cursorTheme.name = "Bibata-Modern-Ice";
      iconTheme.package = pkgs.tela-circle-icon-theme.override {
        colorVariants = [ "black" ];
      };
      iconTheme.name = "Tela-circle-dark";
      theme.package = pkgs.graphite-gtk-theme.override {
        tweaks = [ "rimless" ];
      };
      theme.name = "Graphite-Dark";
    };
  };
}
```
Thunar window appears like:
![image](https://github.com/NixOS/nixpkgs/assets/83867734/e6a83d99-dbf4-4a7f-8520-0cca5b943f50)

While, if I use Nautilus (GNOME default File Manager) in my NixOS, it correctly is shown as:
![image](https://github.com/NixOS/nixpkgs/assets/83867734/04552588-62dd-4dd0-9f55-91ac549de744)

Thunar Graphite theme should appear like the following one I have in my Arch Linux VM:
![image](https://github.com/NixOS/nixpkgs/assets/83867734/b006f8f4-bcc5-4354-80bd-4ed630a3ab12)

Why Thunar seems to not apply the Graphite theme in NixOS?

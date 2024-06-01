From: "nydragon" <nydragon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tmuxPlugins.tmux-nova: init at 1.2.0
Date: Sat, 01 Jun 2024 18:14:30 +0000
Message-ID: <316457.rc1623260832@nixpkgs.nixlore.dev>
In-Reply-To: <316457.patch.0a32172a2255@nixpkgs.nixlore.dev>
References: <316457@nixpkgs.nixlore.dev> <316457.patch.0a32172a2255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316457#discussion_r1623260832
X-GitHub-Login: nydragon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix

I did not manage to get the theme working. [onedark-theme](https://github.com/odedlaz/tmux-onedark-theme) works properly, so maybe you could check what they are doing. ([nixpkgs plugin](https://github.com/o0th/nixpkgs/blob/bac7a262f535aba8e4f79bea193ec1230422da9b/pkgs/misc/tmux-plugins/default.nix#L459))

The configuration I used for testing:
Details
```nix
{ pkgs, ... }:
{
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  services.xserver.enable = true;
  programs.nix-ld.enable = true;
  services.xserver.desktopManager.xfce.enable = true;
  users.users.alice = {
    isNormalUser = true;
    extraGroups = [ "wheel" ];
    initialPassword = "test";
  };

  environment.systemPackages = with pkgs; [ git ];

  programs.tmux = {
    enable = true;
    plugins = with pkgs.tmuxPlugins; [ tmux-nova ];
    extraConfig = ''
      set -g @plugin 'o0th/tmux-nova'

      set -g @nova-nerdfonts true
      set -g @nova-nerdfonts-left 
      set -g @nova-nerdfonts-right 

      set -g @nova-segment-mode "#{?client_prefix,Ω,ω}"
      set -g @nova-segment-mode-colors "#50fa7b #282a36"

      set -g @nova-segment-whoami "#(whoami)@#h"
      set -g @nova-segment-whoami-colors "#50fa7b #282a36"

      set -g @nova-pane "#I#{?pane_in_mode,  #{pane_mode},}  #W"

      set -g @nova-rows 0
      set -g @nova-segments-0-left "mode"
      set -g @nova-segments-0-right "whoami"
    '';
  };

  services.xserver.xkb = {
    layout = "fr";
    variant = "";
  };
  fonts = with pkgs; {
    packages = [ (nerdfonts.override { fonts = [ "Noto" ]; }) ];
  };
  system.stateVersion = "23.11";
}
```
@NovaViper could you please check this out and tell me if I missed something?

From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sddm-astronaut: not working even with config
Date: Wed, 19 Feb 2025 03:07:54 +0000
Message-ID: <374821.c2667403059@nixpkgs.nixlore.dev>
In-Reply-To: <374821@nixpkgs.nixlore.dev>
References: <374821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/374821#issuecomment-2667403059
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This configuration works

```nix
let
  sddm-astronaut = pkgs.sddm-astronaut.override { 
	# Choose theme
    embeddedTheme = "hyprland_kath";

	# Overwrite theme. See: https://github.com/Keyitdev/sddm-astronaut-theme
    #    themeConfig = {
    #    };
  };
in

{
  services = {
    displayManager.sddm = {
      enable = true;
      wayland.enable = true;
      package = pkgs.kdePackages.sddm;
      theme = "sddm-astronaut-theme"; # Name of theme package
      extraPackages = [ sddm-astronaut ]; # Should be here
    };
    displayManager.defaultSession = "hyprland";
  };

  environment.systemPackages = [ sddm-astronaut ]; # And here, also adds a lot of bloat
}
```

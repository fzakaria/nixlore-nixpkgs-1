From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SDDM does not accept password
Date: Wed, 14 Feb 2024 19:05:17 +0000
Message-ID: <283135.c1944426952@nixpkgs.nixlore.dev>
In-Reply-To: <283135@nixpkgs.nixlore.dev>
References: <283135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/283135#issuecomment-1944426952
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

SDDM only works when it is unthemed, but fails when it is themed. Here's my sddm snippet:
```
services.xserver = {
  enable = true;
  xkb.layout = "us";
  displayManager = {
    defaultSession = "hyprland";
    sddm = {
      enable = true;
      wayland.enable = true;
      theme = "where_is_my_sddm_theme";
      settings = {
        Item = {
          id = "cursor";
          visible = "false";
        };

        X11 = {
          ServerArguments = "-nocursor -nolisten tcp";
        };
      };
    };
  };
};

environment.systemPackages = [
  (pkgs.where-is-my-sddm-theme.override {
    themeConfig.General = {
      passwordFontSize = 45;
    };
  })
];
```

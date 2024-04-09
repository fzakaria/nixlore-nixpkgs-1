From: "Ziqi-Yang" <Ziqi-Yang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wechat-uos: init at 1.0.0.238
Date: Tue, 09 Apr 2024 14:34:12 +0000
Message-ID: <293730.c2045338043@nixpkgs.nixlore.dev>
In-Reply-To: <293730@nixpkgs.nixlore.dev>
References: <293730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293730#issuecomment-2045338043
X-GitHub-Login: Ziqi-Yang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I cannot manage to get fcitx5 work.  My WM is `Hyprland` (v0.37.1).
I have these environment variable settings in Hyprland configuration: 
```
        "GDK_BACKEND,wayland,x11"
        "QT_QPA_PLATFORM,wayland;xcb"
        "SDL_VIDEODRIVER,wayland"
        "CLUTTER_BACKEND,wayland"
```
IME related environment variable is set by home manager's fcitx5 settings, which can be found [here](https://github.com/nix-community/home-manager/blob/40a99619da804a78a0b166e5c6911108c059c3a8/modules/i18n/input-method/fcitx5.nix#L27-L34) 
```
  i18n.inputMethod = {
    enabled = "fcitx5";
    fcitx5.addons = with pkgs; [ fcitx5-rime fcitx5-chinese-addons];
  };
```
Neither rime nor default chinese-addons works.

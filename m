From: "Ziqi-Yang" <Ziqi-Yang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wechat-uos: init at 1.0.0.238
Date: Wed, 10 Apr 2024 09:18:58 +0000
Message-ID: <293730.c2046995257@nixpkgs.nixlore.dev>
In-Reply-To: <293730@nixpkgs.nixlore.dev>
References: <293730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293730#issuecomment-2046995257
X-GitHub-Login: Ziqi-Yang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hyprland / Wayland 

After some testing, I find environment variable `QT_IM_MODULES`（note the tailing `S`. The variable is introduced in qt 6.7）should be set to  `wayland`。A recommend setting is `QT_IM_MODULES="wayland;fcitx;ibus"`。[reference](https://fcitx-im.org/wiki/Using_Fcitx_5_on_Wayland#QT_IM_MODULE). 
The source of error: (It may be reported by fcitx5).
![satty-2024-04-10_16-58-26](https://github.com/NixOS/nixpkgs/assets/87977742/6118d52b-fa88-407f-9ff9-e4d332efdddc)


Besides, IDW why Wechat will call `lsblk` @pokon548  . Here is the command log when I open wechat-uos using command line:
```
❯ env QT_IM_MODULES="wayland" wechat-uos
libpng warning: iCCP: known incorrect sRGB profile

(WeChatAppEx:339617): Gtk-WARNING **: 17:05:56.222: Could not load a pixbuf from icon theme.
This may indicate that pixbuf loaders or the mime database could not be found.
sh: line 1: /usr/bin/lsblk: No such file or directory
sh: line 1: /usr/bin/lsblk: No such file or directory
```

---

Edit0:
After extensive testing, I find the problem has no business with `QT_IM_MODULES` environment variable. It is only related to `QT_IM_MODULE` environment variable (must set it to `fcitx`, which home-manager do it for you already). The problem is that only when I launch wechat-uos from console or from wofi/rofi-wayland which is also launched from console can wechat-uos works properly

--- 

Edit 1:
with environment variable(`home.sessionVariables`) `QT_IM_MODULE=fcitx`
hyprland shortcut key -> kitty/alacritty -> wechat-uos: can work properly
hyprland shortcut key -> rofi-wayland +drun -> wechat-uos: cannot
hyprland shortcut key -> rofi-wayland +run -> wechat-uos: cannot 
hyprland shortcut key -> rofi-wayland +drun -> kitty/alacritty -> wechat-uos: can
hyprland shortcut key -> kitty/alacritty -> rofi-wayland +run -> wechat-uos: can 
hyprland shortcut key -> kitty/alacritty -> rofi-wayland +run -> rofi-wayland +drun -> wechat-uos: can

current solution: open a terminal -> rofi-wayland +drun -> wechat-uos -> close terminal

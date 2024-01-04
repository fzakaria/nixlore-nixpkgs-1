From: "nonetrix" <nonetrix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Wayland] Fcitx5 module should NOT set *_IM_MODULE env variables (likely same thing for IBus)
Date: Thu, 04 Jan 2024 08:54:42 +0000
Message-ID: <270432.c1876727156@nixpkgs.nixlore.dev>
In-Reply-To: <270432@nixpkgs.nixlore.dev>
References: <270432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/270432#issuecomment-1876727156
X-GitHub-Login: nonetrix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there any temporary workaround? I can't find out how to unset it, I don't think there is way besides making it blank which might work? I am confused as to how to get IME to work on Hyprland or Wayland at all though, if I can't get Japanese IME to work it's a complete deal breaker for me personally

Edit, this worked for me personally. Using Fcitx on GTK crashes my Hyprland, but seems the QT one works fine? I am super confused now. But glad to see that IME support seems to be baked into Wayland itself somewhat I just hope it makes it work just as well as Windows in the far future:
```
lib.mkForce = {
    environment.variables = {
      #GTK_IM_MODULE = "fcitx";
      GTK_IM_MODULE = "wayland";
      QT_IM_MODULE = "fcitx";
      XMODIFIERS = "@im=fcitx";
      SDL_IM_MODULE = "fcitx";
      GLFW_IM_MODULE = "ibus";
    };
  };
```
Also you will need this at the top of your file where you set it
```
{
  config, # <-- not needed*
  pkgs, <-- not needed*
  lib,
  ...
}:
```

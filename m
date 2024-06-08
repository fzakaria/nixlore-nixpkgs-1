From: "guttermonk" <guttermonk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Protonup-qt does not start
Date: Sat, 08 Jun 2024 14:40:13 +0000
Message-ID: <316005.c2156060968@nixpkgs.nixlore.dev>
In-Reply-To: <316005@nixpkgs.nixlore.dev>
References: <316005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/316005#issuecomment-2156060968
X-GitHub-Login: guttermonk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same issue here on hyprland. I have these related env variables set:

  environment.sessionVariables = {
    QT_AUTO_SCREEN_SCALE_FACTOR = "1";
    QT_QPA_PLATFORM = "xcb";
    QT_WAYLAND_DISABLE_WINDOWDECORATION = "1";
    XDG_CURRENT_DESKTOP = "Hyprland";
    XDG_SESSION_DESKTOP = "Hyprland";
    XDG_SESSION_TYPE = "wayland";
  };

When I run  `QT_DEBUG_PLUGINS=1 protonup-qt`, I get the following output: [https://pastebin.com/qYDqaKgv](https://pastebin.com/qYDqaKgv)

These thread suggest defining the `QT_QPA_PLATFORM_PLUGIN_PATH` variable, but neither worked for me:
[https://discourse.nixos.org/t/python-qt-qpa-plugin-could-not-find-xcb/8862
](https://discourse.nixos.org/t/python-qt-qpa-plugin-could-not-find-xcb/8862
)[https://discourse.nixos.org/t/how-can-i-build-a-python-package-that-uses-qt/7657](https://discourse.nixos.org/t/how-can-i-build-a-python-package-that-uses-qt/7657)

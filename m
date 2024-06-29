From: "YellowOnion" <YellowOnion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fcitx5-qt/obs: obs segfaults due to fcitx5-qt, using wrong version too.
Date: Sat, 29 Jun 2024 07:47:10 +0000
Message-ID: <323318.c2198031527@nixpkgs.nixlore.dev>
In-Reply-To: <323318@nixpkgs.nixlore.dev>
References: <323318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/323318#issuecomment-2198031527
X-GitHub-Login: YellowOnion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm using sway/wayland
installed obs via home-manager,

Everything was working till I bumped nixpkgs on both home-manager and NixOS about 4 days ago.

```nix
  i18n.inputMethod = {
    enabled = "fcitx5";
    fcitx5.addons = [ pkgs.fcitx5-mozc ];
  };

home.packages = [  (wrapOBS {
        plugins = [ obs-studio-plugins.obs-vkcapture wlrobs ];
      }) ]
```
I tried disabling fcitx in home-manager but that didn't work, I had to unset QT_IM_MODULE, I'm not even sure where that comes from, because I don't explicitly set it anywhere from memory / searching my home-manager config.

You can find my sway/nixos config here: https://github.com/YellowOnion/nixos-config/blob/master/common-gui.nix

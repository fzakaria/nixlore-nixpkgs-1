From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] _1password-gui{,-beta}: Re-enable Wayland support
Date: Sun, 06 Jul 2025 23:12:44 +0000
Message-ID: <422792.c3043094935@nixpkgs.nixlore.dev>
In-Reply-To: <422792@nixpkgs.nixlore.dev>
References: <422792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422792#issuecomment-3043094935
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wrote out a long detailed analysis showing that it was running under wayland and remembered I had a module for supplying electron flags globally. Disabling that fixed it on my end. (Didn't require this PR either, though...)

```nix
  config = mkIf cfg.enable {
    home.sessionVariables = {
      NIXOS_OZONE_WL = "1";
      ELECTRON_OZONE_PLATFORM_HINT = "wayland";
    };

    xdg.configFile."electron-flags.conf".text = ''
      --enable-features=UseOzonePlatform,WaylandWindowDecorations
      --ozone-platform=wayland
      --ozone-platform-hint=wayland
    '';
  };
```

EDIT: Actually, it was running under Xwayland, then. Running it under wayland broke clipboard again and using this PR still didn't fix it with just setting `NIXOS_OZONE_WL`

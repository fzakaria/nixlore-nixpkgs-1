From: "js6pak" <js6pak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sddm Wayland resolution problem on multiple screen with different resolution
Date: Tue, 19 Mar 2024 19:23:28 +0000
Message-ID: <294260.c2007955382@nixpkgs.nixlore.dev>
In-Reply-To: <294260@nixpkgs.nixlore.dev>
References: <294260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/294260#issuecomment-2007955382
X-GitHub-Login: js6pak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Temporary solution until #295839 is merged:
```nix
services.xserver.displayManager.sddm = {
  enable = true;

  wayland = {
    enable = true;
    compositorCommand = "${lib.getExe' pkgs.kdePackages.kwin "kwin_wayland"} --drm --no-lockscreen --no-global-shortcuts --locale1";
  };

  extraPackages = with pkgs; [
    kdePackages.layer-shell-qt
  ];

  settings = {
    General = {
      GreeterEnvironment = lib.concatStringsSep "," [
        "QT_WAYLAND_SHELL_INTEGRATION=layer-shell"
      ];
    };

    Theme = {
      # Both of these are nessecary otherwise the cursor isn't shown at all
      CursorTheme = "breeze_cursors";
      CursorSize = 24;
    };
  };
};
```

You probably also want to copy the display config using [the manual method described on archwiki](https://wiki.archlinux.org/title/SDDM#Match_KDE_display_configuration).

From: "NovaViper" <NovaViper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sddm-astronaut: not working even with config
Date: Thu, 23 Jan 2025 18:43:32 +0000
Message-ID: <374821.c2610696821@nixpkgs.nixlore.dev>
In-Reply-To: <374821@nixpkgs.nixlore.dev>
References: <374821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/374821#issuecomment-2610696821
X-GitHub-Login: NovaViper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It doesn't work for me even after restarting, it keeps saying QtMultimedia module is not installed
```
❯ sddm-greeter-qt6 --test-mode --theme /run/current-system/sw/share/sddm/themes/sddm-astronaut-theme
High-DPI autoscaling Enabled
Reading from "/nix/store/9zy84hnl6dhbsx24nji24rywlzwvbbw1-desktops/share/wayland-sessions/plasma.desktop"
Reading from "/nix/store/9zy84hnl6dhbsx24nji24rywlzwvbbw1-desktops/share/xsessions/plasmax11.desktop"
Loading theme configuration from "/run/current-system/sw/share/sddm/themes/sddm-astronaut-theme/Themes/astronaut.conf"
Socket error:  "QLocalSocket::connectToServer: Invalid name"
Loading file:///run/current-system/sw/share/sddm/themes/sddm-astronaut-theme/Main.qml...
file:///run/current-system/sw/share/sddm/themes/sddm-astronaut-theme/Main.qml:10:1: module "QtMultimedia" is not installed
     import QtMultimedia
     ^
file:///run/current-system/sw/share/sddm/themes/sddm-astronaut-theme/Main.qml:10:1: module "QtMultimedia" is not installed
     import QtMultimedia
     ^
Fallback to embedded theme
file:///nix/store/n7qy5f46ag2320dajrxdggg788v99kaw-sddm-unwrapped-0.21.0/lib/qt-6/qml/SddmComponents/LayoutBox.qml:35:5: QML Connections: Implicitly defined onFoo properties in Connections are deprecated. Use this syntax instead: function onFoo(<arguments>) { ... }
file:///nix/store/n7qy5f46ag2320dajrxdggg788v99kaw-sddm-unwrapped-0.21.0/lib/qt-6/qml/SddmComponents/ComboBox.qml:105:9: QML Image: Cannot open: file:///nix/store/n7qy5f46ag2320dajrxdggg788v99kaw-sddm-unwrapped-0.21.0/lib/qt-6/qml/SddmComponents/angle-down.png
file:///nix/store/n7qy5f46ag2320dajrxdggg788v99kaw-sddm-unwrapped-0.21.0/lib/qt-6/qml/SddmComponents/ComboBox.qml:105:9: QML Image: Cannot open: file:///nix/store/n7qy5f46ag2320dajrxdggg788v99kaw-sddm-unwrapped-0.21.0/lib/qt-6/qml/SddmComponents/angle-down.png
qrc:/theme/Main.qml:41:5: QML Connections: Implicitly defined onFoo properties in Connections are deprecated. Use this syntax instead: function onFoo(<arguments>) { ... }
Adding view for "DP-2" QRect(0,0 1920x1080)
qt.qml.context: file:///nix/store/n7qy5f46ag2320dajrxdggg788v99kaw-sddm-unwrapped-0.21.0/lib/qt-6/qml/SddmComponents/PictureBox.qml:106:13 Parameter "event" is not declared. Injection of parameters into signal handlers is deprecated. Use JavaScript functions with formal parameters instead.
```
Declaration in my flake
```
  services.displayManager.sddm.theme = "sddm-astronaut-theme";
  environment.systemPackages = with pkgs; [
    (sddm-astronaut.override {
      themeConfig = {
        # [General]
        CustomBackground = true;
        Background = config.stylix.image;
        DimBackgroundImage = "0.0";

        # [Blur Settings]
        FullBlur = false;
        PartialBlur = true;
        BlurRadius = 80;

        # [Design Customizations]
        ## Form Customizations
        HaveFormBackground = true;
        FormPosition = "left";

        Font = f.sansSerif.name;
        FontSize = f.sizes.applications;

        ## Colors
        MainColor = c.base05;
        AccentColor = c.base0F;
        # Change password placeholder colors
        placeholderColor = c.base0F;
        IconColor = c.base05;
        # Make form use a darker color
        BackgroundColor = c.base00;

        # [Locale]
        HourFormat = "\"hh:mm A\"";
        DateFormat = "\"dddd, MMMM d, yyyy\"";

        # [Interface Behavior]
        #ForceHideVirtualKeyboardButton = "true";
      };
    })
  ];
```
Sys info:
```
❯ nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.10, NixOS, 25.05 (Warbler), 25.05.20250121.9e4d519`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.25.4`
 - nixpkgs: `/nix/store/irknf7niks2djxz4csh7sr44wwrs082y-source`
```

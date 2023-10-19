From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/qt: multiple fixes
Date: Thu, 19 Oct 2023 19:28:56 +0000
Message-ID: <262051.rc1366017402@nixpkgs.nixlore.dev>
In-Reply-To: <262051.patch.38623a80038f@nixpkgs.nixlore.dev>
References: <262051@nixpkgs.nixlore.dev> <262051.patch.38623a80038f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262051#discussion_r1366017402
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/qt.nix b/nixos/modules/config/qt.nix
> @@ -1,62 +1,66 @@
> [...]
> -    else if isLxqt then [ pkgs.lxqt.lxqt-qtplugin pkgs.lxqt.lxqt-config ]
> -    else if isKde then [ pkgs.libsForQt5.plasma-integration pkgs.libsForQt5.systemsettings ]
> -    else throw "`qt.platformTheme` ${cfg.platformTheme} and `qt.style` ${cfg.style} are not compatible.";
> +  platformPackages = with pkgs; {
> +    gnome = [ qgnomeplatform qgnomeplatform-qt6 ];
> +    gtk2 = [ libsForQt5.qtstyleplugins qt6Packages.qt6gtk2 ];
> +    kde = [ libsForQt5.plasma-integration libsForQt5.systemsettings ];
> +    lxqt = [ lxqt.lxqt-qtplugin lxqt-lxqt-config ];

```suggestion
    lxqt = [ lxqt.lxqt-qtplugin lxqt.lxqt-config ];
```

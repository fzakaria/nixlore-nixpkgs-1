From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] lomiri.*: OTA-5
Date: Thu, 08 Aug 2024 11:14:44 +0000
Message-ID: <332220.rc1709249533@nixpkgs.nixlore.dev>
In-Reply-To: <332220.patch.0eb0e1eee68b@nixpkgs.nixlore.dev>
References: <332220@nixpkgs.nixlore.dev> <332220.patch.0eb0e1eee68b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332220#discussion_r1709249533
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/lomiri/data/lomiri-session/default.nix b/pkgs/desktops/lomiri/data/lomiri-session/default.nix
> @@ -1,153 +1,40 @@
> [...]
> -      --replace-fail '/usr/bin/dbus-update-activation-environment' '@DUAE_BIN@'
> -
> -    substituteInPlace lomiri-session \
> +    substituteInPlace lomiri-session.in \
>        --replace-fail '/usr/libexec/Xwayland.lomiri' '${lib.getBin lomiri}/libexec/Xwayland.lomiri'
> +
> +    substituteInPlace systemd/CMakeLists.txt \
> +      --replace-fail 'pkg_get_variable(SYSTEMD_USER_DIR systemd systemduserunitdir)' 'pkg_get_variable(SYSTEMD_USER_DIR systemd systemduserunitdir DEFINE_VARIABLES prefix=''${CMAKE_INSTALL_PREFIX})'

Set environment variables for pkgconfig should be the simpler way

https://github.com/NixOS/nixpkgs/blob/a1521bc2d16d34067ee45aac75387eaa63f638c0/pkgs/desktops/deepin/core/dde-shell/default.nix#L74

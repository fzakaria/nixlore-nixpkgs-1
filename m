From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hyprland: 0.37.1 -> 0.38.1; hyprcursor: 0.1.5 -> 0.1.6; hyprlandPlugins.hy3: 0.36.0-unstable-2024-03-06 -> 0.38.0
Date: Sat, 06 Apr 2024 18:28:36 +0000
Message-ID: <301899.rc1554651429@nixpkgs.nixlore.dev>
In-Reply-To: <301899.rc1554651062@nixpkgs.nixlore.dev>
References: <301899@nixpkgs.nixlore.dev> <301899.rc1554651062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301899#discussion_r1554651429
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyprcursor/fix-icon-dirs.patch b/pkgs/by-name/hy/hyprcursor/fix-icon-dirs.patch
> @@ -0,0 +1,13 @@
> [...]
> +--- a/libhyprcursor/hyprcursor.cpp
> ++++ b/libhyprcursor/hyprcursor.cpp
> +@@ -14,7 +14,7 @@
> + using namespace Hyprcursor;
> +
> + // directories for lookup
> +-constexpr const std::array<const char*, 1> systemThemeDirs = {"/usr/share/icons"};
> ++constexpr const std::array<const char*, 2> systemThemeDirs = {"/usr/share/icons", "/run/current-system/sw/share/icons"};

Also we should pay attention to the `XCURSOR_PATH` environment variable (I guess
https://www.x.org/archive/X11R7.7/doc/man/man3/Xcursor.3.xhtml
hyprland isn't Xcursor, but it would be nice to be able to set the icon directory based on environment variables like Xcursor does

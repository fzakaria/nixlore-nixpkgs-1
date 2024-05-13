From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hyprland: 0.39.1 -> 0.40.0; hyprwayland-scanner: init at 0.3.4
Date: Mon, 13 May 2024 17:38:10 +0000
Message-ID: <309075.c2108381428@nixpkgs.nixlore.dev>
In-Reply-To: <309075@nixpkgs.nixlore.dev>
References: <309075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309075#issuecomment-2108381428
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Everything's almost working. There's one last thing left to solve.

When building, CMake complains about missing XWayland include paths:
```c
hyprland> CMake Error in CMakeLists.txt:
hyprland>   Imported target "PkgConfig::xdeps" includes non-existent path
hyprland>     "/nix/store/7q83znq247cfc65h3zzq6l82z8dr9d56-xwayland-23.2.6/include"
hyprland>   in its INTERFACE_INCLUDE_DIRECTORIES.  Possible reasons include:
hyprland>   * The path was deleted, renamed, or moved to another location.
hyprland>   * An install or uninstall procedure did not complete successfully.
hyprland>   * The installation package was faulty and references files it does not
hyprland>   provide.
```

Checking the out dir of `xwayland`, it seems there isn't any `include` dir, even though it's referenced by its pkg-config file.
Upstream, we fixed this by using [an override](https://github.com/hyprwm/Hyprland/blob/47874f09f4d14703fe0c483a46b345c7be601ace/nix/overlays.nix#L67-L75).

Ideally, this should be fixed in xwayland upstream. I've tested the latest tag, `24.0.99.902`, but it still references the non-existent path. Pinging @emantor.

Alternatively, we could solve the problem if we could remove the path from `INTERFACE_INCLUDE_DIRECTORIES`.

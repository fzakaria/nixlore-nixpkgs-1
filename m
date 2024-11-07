From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/32] Update LXQt to version 2.1.0
Date: Thu, 07 Nov 2024 13:53:01 +0000
Message-ID: <354205.rc1832719573@nixpkgs.nixlore.dev>
In-Reply-To: <354205.rc1832696307@nixpkgs.nixlore.dev>
References: <354205@nixpkgs.nixlore.dev> <354205.rc1832696307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354205#discussion_r1832719573
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/lxqt/lxqt-wayland-session/default.nix b/pkgs/desktops/lxqt/lxqt-wayland-session/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [
> +    cmake
> +    lxqt-build-tools
> +    pkg-config
> +    qttools
> +    wrapQtAppsHook

There are some hardcoded paths in this project that you need to pay attention to, eg：

https://github.com/lxqt/lxqt-wayland-session/blob/c8cbc996b58bce24c2564b62b99c4f6970106bf3/startlxqtwayland.in#L82

https://github.com/lxqt/lxqt-wayland-session/blob/c8cbc996b58bce24c2564b62b99c4f6970106bf3/configurations/labwc/autostart#L6

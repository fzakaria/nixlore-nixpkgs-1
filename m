From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] efibooteditor: init at 1.5.3
Date: Mon, 26 May 2025 07:50:57 +0000
Message-ID: <411030.rc2106766282@nixpkgs.nixlore.dev>
In-Reply-To: <411030.rc2106687777@nixpkgs.nixlore.dev>
References: <411030@nixpkgs.nixlore.dev> <411030.rc2106687777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411030#discussion_r2106766282
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ef/efibooteditor/package.nix b/pkgs/by-name/ef/efibooteditor/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +
> +  buildInputs = [ zlib ] ++ lib.optional stdenv.hostPlatform.isLinux efivar;
> +
> +  nativeBuildInputs = [
> +    cmake
> +    pkg-config
> +    qt6.qttools
> +    qt6.wrapQtAppsHook

setting aside kde for now, I'm just trying to understand why we need `qtbase` and `qtwayland`

this package works fine on

- nixos x11 (xfce) with `qt.enable = false` and not needing `qtbase`
- nixos wayland (niri wm) with `qt.enable = false` and not needing `qtwayland`

I have no problem with adding them but just want to be sure they are really required. does it not work on non-nixos linux? Edit: confirmed it works on alpine linux live environment with awesomewm

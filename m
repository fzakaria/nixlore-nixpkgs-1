From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libproxy: 0.4.18 -> 0.5.3
Date: Sun, 10 Dec 2023 02:19:02 +0000
Message-ID: <272353.rc1421672425@nixpkgs.nixlore.dev>
In-Reply-To: <272353.rc1416960384@nixpkgs.nixlore.dev>
References: <272353@nixpkgs.nixlore.dev> <272353.rc1416960384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272353#discussion_r1421672425
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libproxy/default.nix b/pkgs/development/libraries/libproxy/default.nix
> @@ -1,82 +1,77 @@
> [...]
> -  cmakeFlags = [
> -    "-DWITH_PYTHON2=OFF"
> -    "-DPYTHON3_SITEPKG_DIR=${placeholder "py3"}/${python3.sitePackages}"
> -  ] ++ lib.optional (enableJavaScript && !stdenv.hostPlatform.isDarwin) "-DWITH_MOZJS=ON";
> -
> -  postFixup = lib.optionalString stdenv.isLinux ''
> -    # config_gnome3 uses the helper to find GNOME proxy settings
> -    wrapProgram $out/libexec/pxgsettings --prefix XDG_DATA_DIRS : "${gsettings-desktop-schemas}/share/gsettings-schemas/${gsettings-desktop-schemas.name}"

😒 https://github.com/libproxy/libproxy/commit/3e06882f03afd7020da050902169b9e81fa23163

The new location seems to be https://github.com/libproxy/libproxy/tree/main/src/backend/plugins/config-gnome .

No idea if we need to wrap the proxy binary instead.

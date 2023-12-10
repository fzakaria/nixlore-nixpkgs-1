From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libproxy: 0.4.18 -> 0.5.3
Date: Sun, 10 Dec 2023 12:04:11 +0000
Message-ID: <272353.rc1421737654@nixpkgs.nixlore.dev>
In-Reply-To: <272353.rc1416960384@nixpkgs.nixlore.dev>
References: <272353@nixpkgs.nixlore.dev> <272353.rc1416960384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272353#discussion_r1421737654
X-GitHub-Login: jtojnar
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

`proxy` program is [just a test tool](https://github.com/libproxy/libproxy/blob/42b58efd268bc0726dd4ec4e6a37d6ebb5e09cb5/src/tools/proxy.8#L5) so wrapping it will not help. Looks like the backends are all compiled into libpxbackend.

The only option is patching it as in https://github.com/NixOS/nixpkgs/pull/271037

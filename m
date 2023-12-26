From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libproxy: 0.4.18 -> 0.5.3
Date: Tue, 26 Dec 2023 01:57:53 +0000
Message-ID: <272353.rc1436191549@nixpkgs.nixlore.dev>
In-Reply-To: <272353.rc1416960384@nixpkgs.nixlore.dev>
References: <272353@nixpkgs.nixlore.dev> <272353.rc1416960384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272353#discussion_r1436191549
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

I have pushed a patch + update script to update it (depends on https://github.com/NixOS/nixpkgs/pull/276828). The patch is suboptimal for now (the source is created multiple times) but at least it can be generated automatically.

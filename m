From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chia-desktop-bin: init at 2.1.4
Date: Fri, 16 Feb 2024 23:03:37 +0000
Message-ID: <288653.rc1493059333@nixpkgs.nixlore.dev>
In-Reply-To: <288653.patch.bf4fc78e23a6@nixpkgs.nixlore.dev>
References: <288653@nixpkgs.nixlore.dev> <288653.patch.bf4fc78e23a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288653#discussion_r1493059333
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chia-desktop-bin/package.nix b/pkgs/by-name/ch/chia-desktop-bin/package.nix
> @@ -0,0 +1,184 @@
> [...]
> +    mv usr/share $out/share
> +    chmod +x $out/opt/chia/chia-blockchain
> +    patchelf --set-interpreter ${stdenv.cc.bintools.dynamicLinker} \
> +        $out/opt/chia/chia-blockchain
> +    wrapProgramShell $out/opt/chia/chia-blockchain \
> +        --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform=wayland --enable-features=WaylandWindowDecorations}}" \
> +        --prefix XDG_DATA_DIRS : "${gtk3}/share/gsettings-schemas/${gtk3.name}/" \
> +        --prefix LD_LIBRARY_PATH : ${libPath}:$out/opt/chia

Setting LD_LIBRARY_PATH should be avoided as much as possible as it causes lots of issues. If you are using autopatchelfHook then it is probably not required for all libraries. Please try to reduce the libraries that use this to a minimum.

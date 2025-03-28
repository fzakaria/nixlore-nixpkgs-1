From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] code-cursor: 0.45.14 -> 0.47.8
Date: Fri, 28 Mar 2025 10:35:51 +0000
Message-ID: <393609.rc2018352144@nixpkgs.nixlore.dev>
In-Reply-To: <393609.patch.bdd26e1c12af@nixpkgs.nixlore.dev>
References: <393609@nixpkgs.nixlore.dev> <393609.patch.bdd26e1c12af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393609#discussion_r2018352144
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/code-cursor/package.nix b/pkgs/by-name/co/code-cursor/package.nix
> @@ -68,13 +162,18 @@ stdenvNoCC.mkDerivation {
> [...]
> +      # mkdir -p $out/share/cursor
> +      # cp -ar ${appimageContents}/usr/share $out/
> +
> +      rsync -a -q ${appimageContents}/usr/share $out/ --exclude "*.so"
> +
> +      # # Replace the supplied libraries with nixpkgs versions
> +      # rm $out/share/cursor/{libEGL.sl,libffmpeg.so,libGLESv2.so,libvk_swiftshader.so,libvulkan.so.1}
> +      # ln -s ${egl-wayland}/lib/libEGL.so $out/share/cursor/libEGL.so

Is this supposed to be left commented?

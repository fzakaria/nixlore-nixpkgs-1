From: "mdarocha" <mdarocha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] universal-android-debloater: unstable-2023-04-10
Date: Wed, 15 Nov 2023 21:06:51 +0000
Message-ID: <267729.rc1394802350@nixpkgs.nixlore.dev>
In-Reply-To: <267729.r1732987558@nixpkgs.nixlore.dev>
References: <267729@nixpkgs.nixlore.dev> <267729.r1732987558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267729#discussion_r1394802350
X-GitHub-Login: mdarocha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/universal-android-debloater/default.nix b/pkgs/misc/universal-android-debloater/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +  buildFeatures = [ "iced/glow" ];
> +  postInstall = with pkgs; ''
> +    wrapProgram $out/bin/uad_gui \
> +      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ fontconfig freetype libglvnd xorg.libX11 xorg.libXcursor xorg.libXrandr xorg.libXi ]} \
> +      --suffix PATH : ${lib.makeBinPath [ android-tools ]}
> +    '';
> +
> +  meta = with lib; {

You don't have to make a separate PR for adding yourself to maintainers-list.nix. Just add an additional commit in this PR. That way, you can mark yourself as the maintainer of this package, by adding `meta.maintainers`.

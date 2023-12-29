From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] universal-android-debloater: init at 0.6.1
Date: Fri, 29 Dec 2023 18:07:22 +0000
Message-ID: <269661.rc1438359496@nixpkgs.nixlore.dev>
In-Reply-To: <269661.rc1437989684@nixpkgs.nixlore.dev>
References: <269661@nixpkgs.nixlore.dev> <269661.rc1437989684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269661#discussion_r1438359496
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/universal-android-debloater/package.nix b/pkgs/by-name/un/universal-android-debloater/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +
> +  preCheck = ''
> +    export HOME="$(mktemp -d)"
> +  '';
> +
> +  postInstall = ''
> +    wrapProgram $out/bin/uad_gui \
> +      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ fontconfig freetype libglvnd xorg.libX11 xorg.libXcursor xorg.libXi xorg.libXrandr ]} \

> Can we avoid LD_LIBRARY_PATH somehow?

This suggestion is crazy and will probably blow up lots of things started from that shell.

I think we can keep it for the wrapper if there is no good alternative.

From: "sugar700" <sugar700@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] universal-android-debloater: init at 0.6.1
Date: Fri, 29 Dec 2023 09:06:05 +0000
Message-ID: <269661.rc1438103719@nixpkgs.nixlore.dev>
In-Reply-To: <269661.rc1437989684@nixpkgs.nixlore.dev>
References: <269661@nixpkgs.nixlore.dev> <269661.rc1437989684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269661#discussion_r1438103719
X-GitHub-Login: sugar700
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

Looked into patching `winit` dependency, I don't think it's practical to change what https://github.com/rust-windowing/winit/blob/ca1674519ab3d8df4ce231fe018196a3981c7dea/src/platform_impl/linux/x11/xdisplay.rs does. I think removing `LD_LIBRARY_PATH` requirement would involve a large rewrite of winit's X11 code.

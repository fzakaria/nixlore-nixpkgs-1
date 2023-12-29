From: "sugar700" <sugar700@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] universal-android-debloater: init at 0.6.1
Date: Fri, 29 Dec 2023 08:37:58 +0000
Message-ID: <269661.rc1438092392@nixpkgs.nixlore.dev>
In-Reply-To: <269661.rc1437989684@nixpkgs.nixlore.dev>
References: <269661@nixpkgs.nixlore.dev> <269661.rc1437989684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269661#discussion_r1438092392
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

This program depends on `iced_winit`, which depends on `winit`, which depends on `x11-dl`, which uses `dlopen` function in https://github.com/AltF02/x11-rs/blob/ff57a942e5a4d35d8660362a8ca2ac0c02fa4852/x11-dl/src/link.rs. I have no idea how to patch Rust dependencies in Nixpkgs, so `LD_LIBRARY_PATH` is the simplest way around that.

If I could patch `winit` to use `x11` instead of `x11-dl`, I would do so, but I have no idea if that's even possible with `buildRustPackage`. I think it may be possible to use the `[patch]` section (https://doc.rust-lang.org/cargo/reference/overriding-dependencies.html#the-patch-section) to do so, and I may want to try it I guess.

Curiously, iced developers themselves say to use `LD_LIBRARY_PATH` on NixOS: https://github.com/iced-rs/iced/blob/dd249a1d11c68b8fee1828d58bae158946ee2ebd/DEPENDENCIES.md.

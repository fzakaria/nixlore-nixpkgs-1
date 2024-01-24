From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] duckstation: unstable-2023-09-30 -> 0.1-6292
Date: Wed, 24 Jan 2024 15:21:30 +0000
Message-ID: <277565.rc1465080183@nixpkgs.nixlore.dev>
In-Reply-To: <277565.rc1457215866@nixpkgs.nixlore.dev>
References: <277565@nixpkgs.nixlore.dev> <277565.rc1457215866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277565#discussion_r1465080183
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/duckstation/default.nix b/pkgs/applications/emulators/duckstation/default.nix
> @@ -110,14 +89,28 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +        vulkan-loader
> +      ] ++ cubeb.passthru.backendLibs);
> +    in [
> +      "--prefix LD_LIBRARY_PATH : ${libPath}"
> +    ];
> +
> +  # https://github.com/stenzek/duckstation/blob/master/scripts/appimage/apprun-hooks/default-to-x11.sh
> +  # Can't avoid the double wrapping, the binary wrapper from qtWrapperArgs doesn't support --run

So, I'll reiterate the points:
- This wrapping is done to match upstream's behavior. The AppImages have Wayland as an opt-in (and not opt-out) because they think that the Wayland experience on PCSX2/DuckStation isn't good enough for it to be the default. See `https://github.com/PCSX2/pcsx2/pull/10179`. It is important to respect this when making a package of their program.
- So, if I have to do the above while not double wrapping, then I need to "revert" #225881's behavior (that is, make `wrapQtAppsHook` use `makeWrapper` instead of `makeBinaryWrapper`). I don't know how to do that.

Also, no one said anything [when I did the same thing on PCSX2](https://github.com/NixOS/nixpkgs/pull/273330).

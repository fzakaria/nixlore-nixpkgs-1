From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] duckstation: unstable-2023-09-30 -> 0.1-6292
Date: Wed, 24 Jan 2024 14:32:29 +0000
Message-ID: <277565.rc1465002319@nixpkgs.nixlore.dev>
In-Reply-To: <277565.rc1457215866@nixpkgs.nixlore.dev>
References: <277565@nixpkgs.nixlore.dev> <277565.rc1457215866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277565#discussion_r1465002319
X-GitHub-Login: SuperSandro2000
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

Double wrapping is really bad as the program thinks that it was started as .name-wrapped which really is the name of the first wrapper after the other one was applied on top. 

Also instead of adding a new magic variable which does things, why can't we tell people to just export QT_QPA_PLATFORM=xcb for duckstation? That would avoid the problem entirely.

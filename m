From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] duckstation: unstable-2023-09-30 -> 0.1-6292
Date: Thu, 18 Jan 2024 10:14:13 +0000
Message-ID: <277565.rc1457221060@nixpkgs.nixlore.dev>
In-Reply-To: <277565.rc1457215866@nixpkgs.nixlore.dev>
References: <277565@nixpkgs.nixlore.dev> <277565.rc1457215866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277565#discussion_r1457221060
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

Doing this would increase startup time, though.
So... which one is less bad? Double wrapping, or longer startup time?
(Also, if I do the latter, it should be changed on PCSX2 too for consistency)

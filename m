From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] darwin: change the SDK pattern, update the SDKs, and update source releases
Date: Thu, 03 Oct 2024 13:43:07 +0000
Message-ID: <346043.rc1786251897@nixpkgs.nixlore.dev>
In-Reply-To: <346043.patch.54d591b2b4a7@nixpkgs.nixlore.dev>
References: <346043@nixpkgs.nixlore.dev> <346043.patch.54d591b2b4a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346043#discussion_r1786251897
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cm/cmake/package.nix b/pkgs/by-name/cm/cmake/package.nix
> @@ -181,6 +181,14 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>  
> +  # Undo some of `fixCmakeFiles` for Darwin to make sure that checks libraries in the SDK find them
> +  # (e.g., `find_library(MATH_LIBRARY m)` should find `$SDKROOT/usr/lib/libm.tbd`).
> +  postFixup = lib.optionalString stdenv.hostPlatform.isDarwin ''
> +    substituteInPlace "$out/share/cmake-${lib.versions.majorMinor finalAttrs.version}/Modules/Platform/Darwin.cmake" \
> +       --replace-fail '/var/empty/include' '/usr/include' \
> +       --replace-fail '/var/empty/lib' '/usr/lib'
> +  '';

Really feeling @K900’s desire to kill this filter off. I would be happier if we could avoid mangling this file in the first place, but… this is… fine, I guess. Maybe you should include the `}` in the string here to make it a bit more targeted in case upstream changes this in a way that starts picking up system paths in future?

Are we sure `hostPlatform` is the right thing here? I guess yes?

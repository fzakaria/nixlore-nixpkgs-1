From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] darwin: change the SDK pattern, update the SDKs, and update source releases
Date: Thu, 03 Oct 2024 22:28:11 +0000
Message-ID: <346043.rc1786906174@nixpkgs.nixlore.dev>
In-Reply-To: <346043.rc1786251897@nixpkgs.nixlore.dev>
References: <346043@nixpkgs.nixlore.dev> <346043.rc1786251897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346043#discussion_r1786906174
X-GitHub-Login: reckenrode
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

It’s needed when targeting Darwin, which conceivably includes from non-Darwin to Darwin cross.

From: "gracicot" <gracicot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vcpkg: fix binaries not being able to find libstdc++
Date: Tue, 23 Jul 2024 14:16:41 +0000
Message-ID: <329033.rc1688149151@nixpkgs.nixlore.dev>
In-Reply-To: <329033.patch.c860316dbc98@nixpkgs.nixlore.dev>
References: <329033@nixpkgs.nixlore.dev> <329033.patch.c860316dbc98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329033#discussion_r1688149151
X-GitHub-Login: gracicot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vc/vcpkg/package.nix b/pkgs/by-name/vc/vcpkg/package.nix
> @@ -32,6 +32,10 @@ stdenvNoCC.mkDerivation (finalAttrs: {
>    installPhase = ''
>        runHook preInstall
>  
> +      # If we don’t turn this off, then you won’t be able to run binaries that
> +      # are installed by vcpkg.
> +      find triplets -name '*linux*.cmake' -exec bash -c 'echo "set(VCPKG_FIXUP_ELF_RPATH OFF)" >> "$1"' -- {} \;

Please use X_VCPKG_RPATH_KEEP_SYSTEM_PATHS, as vcpkg need to patch rpath for dependencies with dynamic libraries installed in the installation prefix.

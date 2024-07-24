From: "Guekka" <Guekka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vcpkg: fix binaries not being able to find libstdc++
Date: Wed, 24 Jul 2024 14:35:18 +0000
Message-ID: <329033.rc1689937789@nixpkgs.nixlore.dev>
In-Reply-To: <329033.rc1689904234@nixpkgs.nixlore.dev>
References: <329033@nixpkgs.nixlore.dev> <329033.rc1689904234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329033#discussion_r1689937789
X-GitHub-Login: Guekka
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
> +      find triplets -name '*linux*.cmake' -exec bash -c 'echo "set(X_VCPKG_RPATH_KEEP_SYSTEM_PATHS ON)" >> "$1"' -- {} \;

> but I would prefer if we stay explicit about which triplet we patch

Currently, there is one Linux triplet, or 21 if we include community

Do you see a reason for not patching all of them? This change seems necessary for everything on NixOS (but maybe not for Nix on another distro?)

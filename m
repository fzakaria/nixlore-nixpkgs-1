From: "Jayman2000" <Jayman2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vcpkg: fix binaries not being able to find libstdc++
Date: Wed, 24 Jul 2024 21:19:49 +0000
Message-ID: <329033.rc1690465334@nixpkgs.nixlore.dev>
In-Reply-To: <329033.rc1689904234@nixpkgs.nixlore.dev>
References: <329033@nixpkgs.nixlore.dev> <329033.rc1689904234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329033#discussion_r1690465334
X-GitHub-Login: Jayman2000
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

> Sorry for asking for a change again.

That’s fine. I do the same thing when I’m reviewing pull requests.

> Is it possible to move it to the `postPatch` phase since we already patch toolchain/triplets file there?

Done.

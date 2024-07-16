From: "gracicot" <gracicot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] vcpkg{,-tool}: miscellaneous fixups
Date: Tue, 16 Jul 2024 18:40:19 +0000
Message-ID: <323866.rc1679897137@nixpkgs.nixlore.dev>
In-Reply-To: <323866.patch.746e20e83a10@nixpkgs.nixlore.dev>
References: <323866@nixpkgs.nixlore.dev> <323866.patch.746e20e83a10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323866#discussion_r1679897137
X-GitHub-Login: gracicot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vc/vcpkg-tool/package.nix b/pkgs/by-name/vc/vcpkg-tool/package.nix
> @@ -47,31 +51,139 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +
> +    NIX_VCPKG_WRITABLE_PATH=$(get_vcpkg_path)
> +
> +    ${lib.concatMapStringsSep "\n" ({ env, default, ... }: ''${env}=''${${env}-"${default}"}'') argsWithDefault}
> +
> +    export PATH="${lib.makeBinPath runtimeDeps}''${PATH:+":$PATH"}"
> +
> +    ARGS=( "$@" )

The problem seems to originate from here. I changed the script to output the values. Here's what I did:
```
ARGS=( "$@" )
echo "REALLY_ALL_ARGS $@"
echo "ARGS ${ARGS}"
```
Here's the output I see in my project:
```
REALLY_ALL_ARGS install --triplet wasm32-unknown-emscripten --vcpkg-root /Users/grc/Workspace/github/nixpkgs/result/share/vcpkg --x-wait-for-lock --x-manifest-root=/Users/user/project --x-install-root=/Users/user/project/build/dev-emscripten/vcpkg_installed --host-triplet=aarch64-darwin-clang --overlay-triplets=/Users/user/project/triplets
ARGS install
```
Here `ARGS` should not be just `install`, it should be an array with all the args above, if I understood the scripts correctly.

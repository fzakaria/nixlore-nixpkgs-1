From: "eliandoran" <eliandoran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ut1999: init at 469d
Date: Sun, 03 Mar 2024 06:55:54 +0000
Message-ID: <292888.rc1510197341@nixpkgs.nixlore.dev>
In-Reply-To: <292888.rc1510160627@nixpkgs.nixlore.dev>
References: <292888@nixpkgs.nixlore.dev> <292888.rc1510160627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292888#discussion_r1510197341
X-GitHub-Login: eliandoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ut/ut1999/package.nix b/pkgs/by-name/ut/ut1999/package.nix
> @@ -0,0 +1,122 @@
> [...]
> +    makeWrapper "$out/System64/ut-bin" "$out/bin/ut-bin" \
> +      --suffix LD_LIBRARY_PATH : "${lib.strings.makeLibraryPath [
> +        libGL
> +        SDL2
> +        openal
> +        libmpg123
> +        libxmp
> +      ]}"

@Atemu , ~I've just realised I've put the `makeWrapper` in the wrong place (it should have been in the `oldUnrealPatch` sub-derivation). Nevertheless, `autoPatchElfHook` does not have an effect here. I think it's because the UT binary attempts to load them dynamically. The other dependencies (for example, `wxGTK32`) are caught by the elf hook.~

By removing the bundled `libopenal`, `libSDL2` in the `installPhase` of the old unreal patch sub-derivation I was able to let `autoPatchelfHook` see the missing dependencies. There was also a dependency to `libfmod` that I could not find in nixpkgs, so I let the originally bundled one. This removes the need for adjusting the `LD_LIBRARY_PATH`.

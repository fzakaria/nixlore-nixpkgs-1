From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sdl3-image: init at 3.2.4
Date: Tue, 04 Mar 2025 17:46:40 +0000
Message-ID: <384531.rc1979934752@nixpkgs.nixlore.dev>
In-Reply-To: <384531.rc1978334516@nixpkgs.nixlore.dev>
References: <384531@nixpkgs.nixlore.dev> <384531.rc1978334516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384531#discussion_r1979934752
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sd/sdl3-image/package.nix b/pkgs/by-name/sd/sdl3-image/package.nix
> @@ -0,0 +1,80 @@
> [...]
> +  prePatch = ''
> +    substituteInPlace cmake/sdl3-image.pc.in \
> +      --replace-fail '@CMAKE_INSTALL_LIBDIR@' 'lib' \
> +      --replace-fail '@CMAKE_INSTALL_INCLUDEDIR@' 'include'
> +  '';
> +
> +  cmakeFlags = [
> +    # disable dynamically loaded dependencies

Turns out I was wrong, this is needed or the libraries are not added as shared object dependencies and only `dlopen`ed at runtime using `SDL_LoadObject` to avoid loading all dependencies even if only one is needed. This would require modifying the `rpath` of the library for it to work. It's easier to just disable it as the SDL2 does it and if a need arises modify the derivation later to support it.

This can be achieved with a single flag though:

```nix
(lib.cmakeBool "SDLIMAGE_DEPS_SHARED" true)
```

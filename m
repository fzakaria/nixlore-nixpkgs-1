From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sdl3-image: init at 3.2.4
Date: Mon, 03 Mar 2025 22:31:10 +0000
Message-ID: <384531.rc1978334516@nixpkgs.nixlore.dev>
In-Reply-To: <384531.patch.0773546b4603@nixpkgs.nixlore.dev>
References: <384531@nixpkgs.nixlore.dev> <384531.patch.0773546b4603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384531#discussion_r1978334516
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

Why do we do that? This means that, for example, the `libpng` from `buildInputs` is unused if I understood the CMakeLists correctly

From: "evysgarden" <evysgarden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sdl3-image: init at 3.2.4
Date: Tue, 04 Mar 2025 17:51:13 +0000
Message-ID: <384531.rc1979941266@nixpkgs.nixlore.dev>
In-Reply-To: <384531.rc1978334516@nixpkgs.nixlore.dev>
References: <384531@nixpkgs.nixlore.dev> <384531.rc1978334516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384531#discussion_r1979941266
X-GitHub-Login: evysgarden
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

~~ah, that makes sense. altho i find it to be poorly named by the sdl team as "shared" does not sound like "dlopened". oh well, fixing~~

misread, still a bit weirdly handled

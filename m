From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] satdump: init at 1.2.2
Date: Sun, 18 May 2025 00:55:25 +0000
Message-ID: <369540.rc2094292676@nixpkgs.nixlore.dev>
In-Reply-To: <369540.patch.c1baf807e81d@nixpkgs.nixlore.dev>
References: <369540@nixpkgs.nixlore.dev> <369540.patch.c1baf807e81d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369540#discussion_r2094292676
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sa/satdump/package.nix b/pkgs/by-name/sa/satdump/package.nix
> @@ -0,0 +1,111 @@
> [...]
> +    ++ lib.optional withSourceBladeRF libbladeRF;
> +
> +  cmakeFlags = lib.optional (!withGUI) "-DBUILD_GUI=OFF";
> +
> +  postPatch = ''
> +    substituteInPlace src-core/CMakeLists.txt \
> +      --replace-fail '$'{CMAKE_INSTALL_PREFIX}/'$'{CMAKE_INSTALL_LIBDIR} '$'{CMAKE_INSTALL_FULL_LIBDIR}
> +  '';

Another extremely minor nitpick (again, you do **not** have to address this): unpacking and patching-related stuff (e.g. `postPatch`) is often ordered after `src` but before configure/build related stuff (e.g. `<nativeB|b>uildInputs`).

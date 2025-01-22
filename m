From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pineflash: init at 0.5.5
Date: Wed, 22 Jan 2025 17:24:11 +0000
Message-ID: <369458.rc1925700003@nixpkgs.nixlore.dev>
In-Reply-To: <369458.patch.06489c0fa2b6@nixpkgs.nixlore.dev>
References: <369458@nixpkgs.nixlore.dev> <369458.patch.06489c0fa2b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369458#discussion_r1925700003
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pineflash/package.nix b/pkgs/by-name/pi/pineflash/package.nix
> @@ -0,0 +1,82 @@
> [...]
> +    libGL
> +    dfu-util
> +    blisp
> +  ];
> +
> +  postFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
> +    patchelf $out/bin/pineflash --add-rpath ${libxkbcommon}/lib
> +    patchelf $out/bin/pineflash --add-rpath ${libGL}/lib

Have you tried using `autoPatchelfHook` ? Or `wrapProgram` ?

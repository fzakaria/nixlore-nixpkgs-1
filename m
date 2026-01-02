From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] highscore: init at 0-unstable-2026-01-01
Date: Fri, 02 Jan 2026 17:34:40 +0000
Message-ID: <368431.rc2658121718@nixpkgs.nixlore.dev>
In-Reply-To: <368431.patch.0c22d8527e04@nixpkgs.nixlore.dev>
References: <368431@nixpkgs.nixlore.dev> <368431.patch.0c22d8527e04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368431#discussion_r2658121718
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libchdr/package.nix b/pkgs/by-name/li/libchdr/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +    (lib.cmakeBool "INSTALL_STATIC_LIBS" stdenv.hostPlatform.isStatic)
> +    (lib.cmakeBool "WITH_SYSTEM_ZLIB" true)
> +    (lib.cmakeBool "WITH_SYSTEM_ZSTD" true)
> +  ];
> +
> +  # Upstream used CMAKE_INSTALL_LIBDIR cause double store path
> +  postFixup = ''
> +    substituteInPlace $out/lib/pkgconfig/libchdr.pc \

Same with includedir:

https://github.com/rtissera/libchdr/blob/07a7dad23378b001f4ab174ef51bd6553f883edd/pkg-config.pc.in#L3

Since we do not use multiple outputs, it might be cleaner to just set the CMake options to `lib` and `include`.

Or ideally fix it upstream as described in https://github.com/jtojnar/cmake-snips#concatenating-paths-when-building-pkg-config-files

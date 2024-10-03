From: "bryango" <bryango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] stdoutisatty: init at 1.0
Date: Thu, 03 Oct 2024 08:54:39 +0000
Message-ID: <345558.rc1785870572@nixpkgs.nixlore.dev>
In-Reply-To: <345558.rc1785396812@nixpkgs.nixlore.dev>
References: <345558@nixpkgs.nixlore.dev> <345558.rc1785396812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345558#discussion_r1785870572
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stdoutisatty/package.nix b/pkgs/by-name/st/stdoutisatty/package.nix
> @@ -0,0 +1,70 @@
> [...]
> +    makeBinaryWrapper
> +  ];
> +
> +  preFixup = ''
> +    # necessary for dynamic loading of `lib/libstdoutisatty.so` at runtime
> +    wrapProgram $out/bin/${finalAttrs.pname} \
> +      --prefix LD_LIBRARY_PATH : "$out/lib"
> +  '';

Changed to use `cmakeFlags` in the newer version. In particular, since the upstream `CMakeLists.txt` specified `LIB_FILE`, we need to override `LIB_FILE` (instead of `LIBDIR`) for it to really work; see the logic around https://github.com/lilydjwg/stdoutisatty/blob/c77075065243f353a13c169941e14a6df7849038/stdoutisatty.c#L9-L16.

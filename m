From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] stdoutisatty: init at 1.0
Date: Wed, 02 Oct 2024 23:40:37 +0000
Message-ID: <345558.rc1785396812@nixpkgs.nixlore.dev>
In-Reply-To: <345558.patch.577ab4198e26@nixpkgs.nixlore.dev>
References: <345558@nixpkgs.nixlore.dev> <345558.patch.577ab4198e26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345558#discussion_r1785396812
X-GitHub-Login: NickCao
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

We should define `LIBDIR` instead: https://github.com/lilydjwg/stdoutisatty/blob/c77075065243f353a13c169941e14a6df7849038/stdoutisatty.c#L14, `LD_LIBRARY_PATH` is too big a hammer.

From: "jcollie" <jcollie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghostty: init at 1.0.0
Date: Thu, 26 Dec 2024 21:50:24 +0000
Message-ID: <368404.rc1898120803@nixpkgs.nixlore.dev>
In-Reply-To: <368404.rc1898117328@nixpkgs.nixlore.dev>
References: <368404@nixpkgs.nixlore.dev> <368404.rc1898117328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368404#discussion_r1898120803
X-GitHub-Login: jcollie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gh/ghostty/package.nix b/pkgs/by-name/gh/ghostty/package.nix
> @@ -0,0 +1,141 @@
> [...]
> +    ln -sf "$vim" "$out/share/vim/vimfiles"
> +  '';
> +
> +  postFixup = ''
> +    patchelf --add-rpath "${lib.makeLibraryPath [ libX11 ]}" "$out/bin/.ghostty-wrapped"
> +  '';
> +
> +  passthru.updateScript = nix-update-script { };

I'm hoping to upstream the zig2nix generation once the dust settles on the 1.0 release, so this may be a moot issue soon.

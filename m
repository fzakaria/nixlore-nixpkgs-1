From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghostty: init at 1.0.0
Date: Fri, 27 Dec 2024 00:50:25 +0000
Message-ID: <368404.rc1898164610@nixpkgs.nixlore.dev>
In-Reply-To: <368404.rc1898117328@nixpkgs.nixlore.dev>
References: <368404@nixpkgs.nixlore.dev> <368404.rc1898117328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368404#discussion_r1898164610
X-GitHub-Login: getchoo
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

This is still an issue now though, and can easily lead to automatic PRs that aren't actually updated correctly. It should be removed until there's support for it

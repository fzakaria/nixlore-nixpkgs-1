From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghostty: init at 1.0.0
Date: Thu, 26 Dec 2024 20:29:14 +0000
Message-ID: <368404.rc1898096818@nixpkgs.nixlore.dev>
In-Reply-To: <368404.patch.d9a2008b64ac@nixpkgs.nixlore.dev>
References: <368404@nixpkgs.nixlore.dev> <368404.patch.d9a2008b64ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368404#discussion_r1898096818
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gh/ghostty/package.nix b/pkgs/by-name/gh/ghostty/package.nix
> @@ -0,0 +1,138 @@
> [...]
> +    ln -sf "$shell_integration/shell-integration" "$out/share/ghostty/shell-integration"
> +
> +    mv "$out/share/vim/vimfiles" "$vim"
> +    ln -sf "$vim" "$out/share/vim/vimfiles"
> +  '';
> +
> +  postFixup = ''
> +    patchelf --add-rpath "${lib.makeLibraryPath [ libX11 ]}" "$out/bin/.ghostty-wrapped"

Should be preFixup so that we don't have to refer to .ghostty-wrapped, but also maybe you can set `dontWrapGApps = true;` and do

```suggestion
    wrapProgram $out/bin/ghostty \
      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ libX11 ]}" \
      "gappsWrapperArgs[@]"
```

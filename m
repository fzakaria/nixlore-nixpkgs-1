From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tabby-terminal: init at 1.0.207
Date: Thu, 16 May 2024 15:01:28 +0000
Message-ID: <303924.rc1603545583@nixpkgs.nixlore.dev>
In-Reply-To: <303924.patch.ac249b87aec0@nixpkgs.nixlore.dev>
References: <303924@nixpkgs.nixlore.dev> <303924.patch.ac249b87aec0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303924#discussion_r1603545583
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tabby-terminal/package.nix b/pkgs/by-name/ta/tabby-terminal/package.nix
> @@ -0,0 +1,72 @@
> [...]
> +    cp -r opt $out
> +    wrapProgram "$out/opt/Tabby/tabby" --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform=wayland --enable-features=WaylandWindowDecorations}} --no-sandbox" --set LD_LIBRARY_PATH=${lib.makeLibraryPath buildInputs}
> +    cp -r usr/* $out
> +
> +    ln -s $out/opt/Tabby/tabby $out/bin/tabby
> +
> +    substituteInPlace $out/share/applications/tabby.desktop \
> +      --replace "/opt" $out/opt

Be careful with absolute path in desktop entry. See https://github.com/NixOS/nixpkgs/issues/308324

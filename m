From: "ChocolateLoverRaj" <ChocolateLoverRaj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tabby-terminal: init at 1.0.207
Date: Fri, 17 May 2024 22:50:34 +0000
Message-ID: <303924.rc1605599890@nixpkgs.nixlore.dev>
In-Reply-To: <303924.rc1603570873@nixpkgs.nixlore.dev>
References: <303924@nixpkgs.nixlore.dev> <303924.rc1603570873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303924#discussion_r1605599890
X-GitHub-Login: ChocolateLoverRaj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tabby-terminal/package.nix b/pkgs/by-name/ta/tabby-terminal/package.nix
> @@ -0,0 +1,72 @@
> [...]
> +    libsecret
> +    musl
> +  ];
> +
> +  postInstall = ''
> +    mkdir -p $out/{opt,bin}
> +    cp -r opt $out
> +    wrapProgram "$out/opt/Tabby/tabby" --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform=wayland --enable-features=WaylandWindowDecorations}} --no-sandbox" --set LD_LIBRARY_PATH=${lib.makeLibraryPath buildInputs}

@SuperSandro2000 should I try adding [`xorg.ico`](https://search.nixos.org/packages?channel=unstable&show=xorg.ico&from=0&size=50&sort=relevance&type=packages&query=ico)?

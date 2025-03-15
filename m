From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdg-desktop-portal-luminous: init at 0.1.8
Date: Sat, 15 Mar 2025 13:28:15 +0000
Message-ID: <389933.rc1996861341@nixpkgs.nixlore.dev>
In-Reply-To: <389933.rc1996488023@nixpkgs.nixlore.dev>
References: <389933@nixpkgs.nixlore.dev> <389933.rc1996488023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389933#discussion_r1996861341
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xd/xdg-desktop-portal-luminous/package.nix b/pkgs/by-name/xd/xdg-desktop-portal-luminous/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +
> +  buildPhase = ''
> +    ninja -C build
> +  '';
> +
> +  installPhase = ''
> +    ninja -C build install
> +  '';

```suggestion
  configurePhase = ''
    runHook preConfigure
    
    meson build --prefix=$out --libdir=$out/lib --libexecdir=$out/libexec --buildtype=release
    
    runHook postConfigure
  '';
  
  ninjaFlags = [
    "-C"
    "build"
  ];
```

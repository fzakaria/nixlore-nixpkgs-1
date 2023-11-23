From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] {wlroots_0_17, tinywl, dwl, waybox, wio}: update
Date: Thu, 23 Nov 2023 14:07:15 +0000
Message-ID: <269359.rc1403434486@nixpkgs.nixlore.dev>
In-Reply-To: <269359.rc1403354561@nixpkgs.nixlore.dev>
References: <269359@nixpkgs.nixlore.dev> <269359.rc1403354561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269359#discussion_r1403434486
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/tinywl/default.nix b/pkgs/applications/window-managers/tinywl/default.nix
> @@ -4,25 +4,29 @@
> [...]
>    nativeBuildInputs = [ pkg-config wayland-scanner ];
>    buildInputs = [ libxkbcommon pixman udev wayland wayland-protocols wlroots ];
>  
> +  buildPhase = ''
> +    runHook preBuild
> +    make -C tinywl
> +    runHook postBuild
> +  '';

```
configuring
no configure script, doing nothing
building
no Makefile or custom buildPhase, doing nothing
installing
cp: -r not specified; omitting directory 'tinywl'
```

buildTarget will not change sourceRoot， but set `sourceRoot` will break patches form wlroots

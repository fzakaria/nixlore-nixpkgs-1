From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cosmic-player: init at unstable-2024-03-13
Date: Wed, 23 Oct 2024 16:57:00 +0000
Message-ID: <350710.rc1813188485@nixpkgs.nixlore.dev>
In-Reply-To: <350710.rc1813117903@nixpkgs.nixlore.dev>
References: <350710@nixpkgs.nixlore.dev> <350710.rc1813117903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350710#discussion_r1813188485
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosmic-player/package.nix b/pkgs/by-name/co/cosmic-player/package.nix
> @@ -0,0 +1,94 @@
> [...]
> +  runtimeDependencies = [
> +          xorg.libX11
> +          xorg.libXcursor
> +          xorg.libXrandr
> +          xorg.libXi
> +          wayland
> +          libxkbcommon
> +  ];

No, I haven't tested this. I wasn't aware that `autoPatchelfHook` looked at anything outside of `buildInputs`. At the very least, the indentation needs fixing:

```suggestion
  buildInputs = [
    wayland
    libxkbcommon
    alsa-lib
    ffmpeg
    llvmPackages.clang
  ];
  runtimeDependencies = [
    xorg.libX11
    xorg.libXcursor
    xorg.libXrandr
    xorg.libXi
    wayland
    libxkbcommon
  ];
```

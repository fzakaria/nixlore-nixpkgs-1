From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cosmic-comp: optional XWayland and Systemd
Date: Wed, 24 Jan 2024 21:06:19 +0000
Message-ID: <282410.rc1465538740@nixpkgs.nixlore.dev>
In-Reply-To: <282410.rc1463061210@nixpkgs.nixlore.dev>
References: <282410@nixpkgs.nixlore.dev> <282410.rc1463061210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282410#discussion_r1465538740
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosmic-comp/package.nix b/pkgs/by-name/co/cosmic-comp/package.nix
> @@ -57,10 +73,16 @@ rustPlatform.buildRustPackage {
> [...]
> +      --prefix LD_LIBRARY_PATH : ${
> +        lib.makeLibraryPath [
> +          xorg.libX11
> +          xorg.libXcursor
> +          xorg.libXi
> +          xorg.libXrandr
> +        ]
> +      } \

It'd look something like this:

```nix
''
  wrapProgramArgs=(--prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [
    xorg.libX11 xorg.libXcursor xorg.libXi xorg.libXrandr
  ]})
'' + lib.optionalString useXWayland ''
  wrapProgramArgs+=(--prefix PATH : ${lib.makeBinPath [ xwayland ]})
'' + ''
  wrapProgram $out/bin/cosmic-comp "${wrapProgramArgs[@]}"
''
```

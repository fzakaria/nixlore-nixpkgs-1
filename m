From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cosmic-comp: optional XWayland and Systemd
Date: Sun, 28 Jan 2024 10:12:37 +0000
Message-ID: <282410.rc1468811704@nixpkgs.nixlore.dev>
In-Reply-To: <282410.patch.55d718922107@nixpkgs.nixlore.dev>
References: <282410@nixpkgs.nixlore.dev> <282410.patch.55d718922107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282410#discussion_r1468811704
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosmic-comp/package.nix b/pkgs/by-name/co/cosmic-comp/package.nix
> @@ -56,11 +71,13 @@ rustPlatform.buildRustPackage {
> [...]
>          xorg.libX11 xorg.libXcursor xorg.libXi xorg.libXrandr
> -      ]} \
> -      --prefix PATH : ${lib.makeBinPath [ xwayland ]}
> +    ]})
> +  '' + lib.optionalString useXWayland ''
> +    wrapProgramArgs+=(--prefix PATH : ${lib.makeBinPath [ xwayland ]})
> +  '' + ''
> +    wrapProgram $out/bin/cosmic-comp ''${wrapProgramArgs[@]}

I think this needs to be double quoted [to avoid having the shell reinterpret the arguments](https://www.shellcheck.net/wiki/SC2068)

```suggestion
    wrapProgram $out/bin/cosmic-comp "''${wrapProgramArgs[@]}"
```

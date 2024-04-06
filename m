From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] dwarf-fortress: update to 50
Date: Sat, 06 Apr 2024 10:11:38 +0000
Message-ID: <300402.rc1554561302@nixpkgs.nixlore.dev>
In-Reply-To: <300402.patch.91899502a0d7@nixpkgs.nixlore.dev>
References: <300402@nixpkgs.nixlore.dev> <300402.patch.91899502a0d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300402#discussion_r1554561302
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/dwarf-fortress/game.nix b/pkgs/games/dwarf-fortress/game.nix
> @@ -57,25 +72,42 @@ let
> [...]
> +  nativeBuildInputs = lib.optionals isV50 [ autoPatchelfHook ];
> +  buildInputs = lib.optionals isV50 [ SDL2 SDL2_image SDL2_mixer stdenv.cc.cc.lib ];
> +
>    installPhase = ''
>      mkdir -p $out
>      cp -r * $out
> -    rm $out/libs/lib*
> +    ${lib.optionalString (!isV50) "rm -f $out/libs/*.so"}

```suggestion
  '' + lib.optionalString (!isV50) ''
    rm -f $out/libs/*.so
  '' + ''
```
we can save ourselves string interpolation strugle

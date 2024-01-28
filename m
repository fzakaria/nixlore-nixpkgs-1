From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] angband: add meta.platforms, use finalAttrs pattern
Date: Sun, 28 Jan 2024 05:24:54 +0000
Message-ID: <283592.rc1468753721@nixpkgs.nixlore.dev>
In-Reply-To: <283592.patch.1a48d83d1d52@nixpkgs.nixlore.dev>
References: <283592@nixpkgs.nixlore.dev> <283592.patch.1a48d83d1d52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283592#discussion_r1468753721
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/angband/default.nix b/pkgs/games/angband/default.nix
> @@ -1,37 +1,67 @@
> [...]
> +      mkdir -p $out/Applications
> +      cp -r Angband.app $out/Applications
> +
> +      runHook postInstall
> +    ''
> +    else null;
> +
> +  configureFlags = lib.optional finalAttrs.enableSdl2 "--enable-sdl2";

```suggestion
  configureFlags = lib.optional enableSdl2 "--enable-sdl2";
```

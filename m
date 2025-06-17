From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] osu-lazer-bin: set OSU_EXTERNAL_UPDATE_PROVIDER on darwin
Date: Tue, 17 Jun 2025 08:17:14 +0000
Message-ID: <417402.rc2151630447@nixpkgs.nixlore.dev>
In-Reply-To: <417402.patch.57a1bd6002eb@nixpkgs.nixlore.dev>
References: <417402@nixpkgs.nixlore.dev> <417402.patch.57a1bd6002eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417402#discussion_r2151630447
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/os/osu-lazer-bin/package.nix b/pkgs/by-name/os/osu-lazer-bin/package.nix
> @@ -65,11 +65,17 @@ if stdenvNoCC.hostPlatform.isDarwin then
> [...]
> +    nativeBuildInputs = [ makeWrapper ];
> +
>      installPhase = ''
>        runHook preInstall
>        APP_DIR="$out/Applications"
> -      mkdir -p "$APP_DIR"
> -      cp -r . "$APP_DIR"
> +      OSU_WRAPPER="$APP_DIR/osu!.app/Contents"

Nit: one less variable

```diff
-       APP_DIR="$out/Applications"
-       OSU_WRAPPER="$APP_DIR/osu!.app/Contents"
+       OSU_WRAPPER="$out/Applications/osu!.app/Contents"
```

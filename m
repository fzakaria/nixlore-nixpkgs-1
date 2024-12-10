From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] osu-lazer: add native Wayland option
Date: Tue, 10 Dec 2024 13:22:01 +0000
Message-ID: <363908.rc1878085799@nixpkgs.nixlore.dev>
In-Reply-To: <363908.patch.4a6cfdf711eb@nixpkgs.nixlore.dev>
References: <363908@nixpkgs.nixlore.dev> <363908.patch.4a6cfdf711eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363908#discussion_r1878085799
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/os/osu-lazer/package.nix b/pkgs/by-name/os/osu-lazer/package.nix
> @@ -68,8 +69,9 @@ buildDotnetModule rec {
>    fixupPhase = ''
>      runHook preFixup
>  
> -    wrapProgram $out/bin/osu! \
> -      --set OSU_EXTERNAL_UPDATE_PROVIDER 1
> +    wrapProgram $out/bin/osu! ${
> +      lib.optionalString nativeWayland "--set SDL_VIDEODRIVER=wayland"

> Builder called die: makeWrapper doesn't understand the arg OSU_EXTERNAL_UPDATE_PROVIDER

The `=` sign messed you up
```suggestion
      lib.optionalString nativeWayland "--set SDL_VIDEODRIVER wayland"
```

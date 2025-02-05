From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] teamspeak5_client: 5.0.0-beta77 -> 6.0.0-beta2; teamspeak refactors
Date: Wed, 05 Feb 2025 19:18:47 +0000
Message-ID: <377748.rc1943543003@nixpkgs.nixlore.dev>
In-Reply-To: <377748.patch.a8c8d69ddf70@nixpkgs.nixlore.dev>
References: <377748@nixpkgs.nixlore.dev> <377748.patch.a8c8d69ddf70@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377748#discussion_r1943543003
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/teamspeak6-client/package.nix b/pkgs/by-name/te/teamspeak6-client/package.nix
> @@ -90,26 +92,31 @@ stdenv.mkDerivation rec {
> [...]
>  
> -    mkdir -p $out/bin $out/share/${pname} $out/share/icons/hicolor/64x64/apps/
> +    mkdir -p $out/bin $out/share/${finalAttrs.pname} $out/share/icons/hicolor/64x64/apps/
>  
> -    cp -a * $out/share/${pname}
> -    cp logo-256.png $out/share/icons/hicolor/64x64/apps/${pname}.png
> +    cp -a * $out/share/${finalAttrs.pname}
> +    cp logo-256.png $out/share/icons/hicolor/64x64/apps/${finalAttrs.pname}.png

```suggestion
    cp logo-256.png $out/share/icons/hicolor/64x64/apps/teamspeak6-client.png
```

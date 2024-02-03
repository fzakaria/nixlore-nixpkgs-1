From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vvvvvv: 2.3.6 -> 2.4
Date: Sat, 03 Feb 2024 23:53:12 +0000
Message-ID: <280240.rc1477141453@nixpkgs.nixlore.dev>
In-Reply-To: <280240.patch.8d51652b7db0@nixpkgs.nixlore.dev>
References: <280240@nixpkgs.nixlore.dev> <280240.patch.8d51652b7db0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280240#discussion_r1477141453
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/vvvvvv/default.nix b/pkgs/games/vvvvvv/default.nix
> @@ -80,8 +71,13 @@ stdenv.mkDerivation rec {
>  
>      install -Dm755 VVVVVV $out/bin/${pname}
>      install -Dm644 "$src/desktop_version/icon.ico" "$out/share/pixmaps/VVVVVV.png"
> +    cp -r "$src/desktop_version/fonts/" "$out/share/"
> +    cp -r "$src/desktop_version/lang/" "$out/share/"
>  
> -    wrapProgram $out/bin/${pname} --add-flags "-assets ${dataZip}"
> +    wrapProgram $out/bin/${pname} \

```suggestion
    wrapProgram $out/bin/vvvvvv \
```
this shouldn't rely on pname

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] SDL2: 2.30.6 -> 2.30.9
Date: Tue, 10 Sep 2024 15:53:44 +0000
Message-ID: <340077.rc1752240834@nixpkgs.nixlore.dev>
In-Reply-To: <340077.patch.a783e6addd80@nixpkgs.nixlore.dev>
References: <340077@nixpkgs.nixlore.dev> <340077.patch.a783e6addd80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340077#discussion_r1752240834
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sd/SDL2/package.nix b/pkgs/by-name/sd/SDL2/package.nix
> @@ -166,29 +166,28 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -  '';
> +  postInstall =
> +    (if withStatic then
> +      ''rm $out/lib/*.la''
> +     else
> +       ''rm $out/lib/*.a'')
> +    + "\n" +
> +    ''moveToOutput bin/sdl2-config "$dev"'';

```suggestion
  postInstall =
    (if withStatic then
      ''
        rm $out/lib/*.la
      ''
     else
       ''
         rm $out/lib/*.a
       '')
    + ''
      moveToOutput bin/sdl2-config "$dev"
    '';
```

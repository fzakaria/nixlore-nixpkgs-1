From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eudic: fix desktop item
Date: Sun, 15 Dec 2024 13:43:29 +0000
Message-ID: <364811.rc1885709809@nixpkgs.nixlore.dev>
In-Reply-To: <364811.patch.9859761ab8e5@nixpkgs.nixlore.dev>
References: <364811@nixpkgs.nixlore.dev> <364811.patch.9859761ab8e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364811#discussion_r1885709809
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/eu/eudic/package.nix b/pkgs/by-name/eu/eudic/package.nix
> @@ -71,11 +70,16 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    makeWrapper $out/share/eusoft-eudic/eudic $out/bin/eudic \
> +      --inherit-argv0
>  
>      runHook postInstall
>    '';
>  
> +  postFixup = ''
> +    sed -i "s:/usr/share/eusoft-eudic/AppRun:$out/bin/eudic:" $out/share/applications/eusoft-eudic.desktop

```suggestion
    substituteInPlace $out/share/applications/eusoft-eudic.desktop \
      --replace-fail '/usr/share/eusoft-eudic/AppRun' 'eudic'
```

https://github.com/NixOS/nixpkgs/issues/308324

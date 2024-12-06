From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plasticity: Fix EGL
Date: Fri, 06 Dec 2024 03:16:19 +0000
Message-ID: <362253.rc1872514237@nixpkgs.nixlore.dev>
In-Reply-To: <362253.patch.9efa9ce516b3@nixpkgs.nixlore.dev>
References: <362253@nixpkgs.nixlore.dev> <362253.patch.9efa9ce516b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362253#discussion_r1872514237
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/plasticity/package.nix b/pkgs/by-name/pl/plasticity/package.nix
> @@ -117,9 +117,9 @@ stdenv.mkDerivation rec {
> [...]
>  
>    #--use-gl=egl for it to use hardware rendering it seems. Otherwise there are terrible framerates
> -  postInstall = ''
> -    substituteInPlace share/applications/Plasticity.desktop \
> -      --replace-fail 'Exec=Plasticity %U' "Exec=Plasticity --use-gl=egl %U"
> +  postFixup = ''
> +    wrapProgram $out/bin/Plasticity \
> +      --add-flags "--use-gl=egl"

```suggestion
  preFixup = ''
    gappsWrapperArgs+=(--add-flags "--use-gl=egl")
  '';
```

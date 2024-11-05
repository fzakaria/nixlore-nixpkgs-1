From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yandex-browser: 24.7.1.1120-1 -> 24.12.1.712-1
Date: Tue, 05 Nov 2024 08:57:26 +0000
Message-ID: <351447.rc1828968250@nixpkgs.nixlore.dev>
In-Reply-To: <351447.patch.a44ae3632dcd@nixpkgs.nixlore.dev>
References: <351447@nixpkgs.nixlore.dev> <351447.patch.a44ae3632dcd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351447#discussion_r1828968250
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yandex-ffmpeg-codecs/package.nix b/pkgs/by-name/ya/yandex-ffmpeg-codecs/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  unpackPhase = ''
> +    mkdir $TMP/ffmpeg-codecs/ $out/lib/ -p
> +    unzip -X -d $TMP/ffmpeg-codecs/ $src
> +  '';
> +
> +  installPhase = ''
> +    install -vD $TMP/ffmpeg-codecs/libffmpeg.so $out/lib/libffmpeg.so
> +  '';

```suggestion
  installPhase = ''
    runHook preInstall

    install -vD $TMP/ffmpeg-codecs/libffmpeg.so $out/lib/libffmpeg.so

    runHook postInstall
  '';
```

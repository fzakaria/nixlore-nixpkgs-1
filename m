From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] monocraft: 2.4 -> 3.0
Date: Tue, 21 May 2024 08:56:21 +0000
Message-ID: <312267.rc1607919766@nixpkgs.nixlore.dev>
In-Reply-To: <312267.patch.604b680d072e@nixpkgs.nixlore.dev>
References: <312267@nixpkgs.nixlore.dev> <312267.patch.604b680d072e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312267#discussion_r1607919766
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/monocraft/default.nix b/pkgs/data/fonts/monocraft/default.nix
> @@ -18,16 +18,14 @@ stdenv.mkDerivation {
> [...]
>    dontConfigure = true;
>    dontBuild = true;
>  
>    installPhase = ''
>      runHook preInstall
> -    install -Dm644 -t $out/share/fonts/opentype *.otf
> -    install -Dm644 -t $out/share/fonts/truetype *.ttf
> +    find $srcs -name '*.otf' | xargs install -Dm644 --target $out/share/fonts/opentype

Is `find` really necessary here? If it is, `-exec` could be used to avoid xargs
```suggestion
    find $srcs -name '*.otf' -exec install -Dm644 --target $out/share/fonts/opentype {} +
```

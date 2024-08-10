From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] whatsie: init at 4.15.5
Date: Sat, 10 Aug 2024 15:28:12 +0000
Message-ID: <333700.rc1712662975@nixpkgs.nixlore.dev>
In-Reply-To: <333700.r2231466347@nixpkgs.nixlore.dev>
References: <333700@nixpkgs.nixlore.dev> <333700.r2231466347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333700#discussion_r1712662975
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/whatsie/default.nix b/pkgs/applications/networking/instant-messengers/whatsie/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +  buildPhase = ''
> +    export QT_WEBENGINE_ICU_DATA_DIR=${qtwebengine.out}/resources
> +    make -j $(nproc)
> +  '';
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp whatsie $out/bin

```suggestion
    install -Dm755 whatsi -t $out/bin
```

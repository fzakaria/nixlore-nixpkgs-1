From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hawkthorne-journey: init at 1.1.0
Date: Fri, 17 Jan 2025 13:06:22 +0000
Message-ID: <374513.rc1920164195@nixpkgs.nixlore.dev>
In-Reply-To: <374513.patch.c7c6b372e94e@nixpkgs.nixlore.dev>
References: <374513@nixpkgs.nixlore.dev> <374513.patch.c7c6b372e94e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374513#discussion_r1920164195
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/hawkthorne-journey/package.nix b/pkgs/by-name/ha/hawkthorne-journey/package.nix
> @@ -0,0 +1,112 @@
> [...]
> +
> +    mkdir -p $out/bin
> +    makeWrapper ${love}/bin/love $out/bin/hawkthorne \
> +      --add-flags "$out/share/games/hawkthorne/hawkthorne.love"
> +
> +    mkdir -p $out/share/applications
> +    cp ${finalAttrs.desktopItem}/share/applications/* $out/share/applications/
> +  '';

```suggestion
  installPhase = ''
    runHook preInstall

    cd ..
    mkdir -p $out/share/games/hawkthorne
    cp hawkthorne.love $out/share/games/hawkthorne/

    mkdir -p $out/bin
    makeWrapper ${love}/bin/love $out/bin/hawkthorne \
      --add-flags "$out/share/games/hawkthorne/hawkthorne.love"

    mkdir -p $out/share/applications
    cp ${finalAttrs.desktopItem}/share/applications/* $out/share/applications/
    
    runHook postInstall
  '';
```

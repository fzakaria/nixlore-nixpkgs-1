From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] polyphone: add desktop item
Date: Mon, 29 Jan 2024 19:23:55 +0000
Message-ID: <284827.rc1470092655@nixpkgs.nixlore.dev>
In-Reply-To: <284827.patch.a070fb79a468@nixpkgs.nixlore.dev>
References: <284827@nixpkgs.nixlore.dev> <284827.patch.a070fb79a468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284827#discussion_r1470092655
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/polyphone/default.nix b/pkgs/applications/audio/polyphone/default.nix
> @@ -29,8 +29,14 @@ mkDerivation rec {
> [...]
>    installPhase = ''
> +    runHook preInstall
>      install -d $out/bin
>      install -m755 bin/polyphone $out/bin/
> +
> +    mkdir -p $out/share/{applications,icons/hicolor/scalable/apps}
> +    cp -v ./contrib/com.polyphone_soundfonts.polyphone.desktop $out/share/applications/
> +    cp -v ./contrib/polyphone.svg $out/share/icons/hicolor/scalable/apps/

```suggestion
    install -Dm444 ./contrib/com.polyphone_soundfonts.polyphone.desktop -t $out/share/applications/
    install -Dm444 ./contrib/polyphone.svg -t $out/share/icons/hicolor/scalable/apps/
```

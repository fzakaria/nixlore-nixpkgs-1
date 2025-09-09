From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pixieditor: init at 2.0.1.14
Date: Tue, 09 Sep 2025 13:24:51 +0000
Message-ID: <420035.rc2333596655@nixpkgs.nixlore.dev>
In-Reply-To: <420035.patch.0b24b2e6d9b4@nixpkgs.nixlore.dev>
References: <420035@nixpkgs.nixlore.dev> <420035.patch.0b24b2e6d9b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420035#discussion_r2333596655
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pixieditor/package.nix b/pkgs/by-name/pi/pixieditor/package.nix
> @@ -0,0 +1,166 @@
> [...]
> +
> +  postInstall = ''
> +    # install mime type info
> +    install -Dm644 ${./resources/mimeinfo.xml} $out/share/mime/packages/pixieditor.xml
> +
> +    # generate icons
> +    mkdir -p $out/share/icons/hicolor/{scalable,16x16,32x32,64x64,128x128,256x256,512x512}/apps
> +    install -Dm644 ${./resources/pixieditor.svg} $out/share/icons/hicolor/scalable/apps/pixieditor.svg

```suggestion
    install -Dm644 src/PixiEditor/Images/PixiEditorLogo.svg $out/share/icons/hicolor/scalable/apps/pixieditor.svg
```

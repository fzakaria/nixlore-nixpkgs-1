From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pixieditor: init at 2.0.1.14
Date: Fri, 19 Sep 2025 18:21:31 +0000
Message-ID: <420035.rc2364021549@nixpkgs.nixlore.dev>
In-Reply-To: <420035.patch.0b24b2e6d9b4@nixpkgs.nixlore.dev>
References: <420035@nixpkgs.nixlore.dev> <420035.patch.0b24b2e6d9b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420035#discussion_r2364021549
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pixieditor/package.nix b/pkgs/by-name/pi/pixieditor/package.nix
> @@ -0,0 +1,184 @@
> [...]
> +      src/PixiEditor.Extensions.CommonApi/PixiEditor.Extensions.CommonApi.csproj
> +  '';
> +
> +  postInstall = ''
> +    install -Dm644 ${appSettings} $out/lib/pixieditor/appsettings.json;
> +
> +    install -Dm644 ${./mimeinfo.xml} $out/share/mime/packages/pixieditor.xml;
> +    install -Dm644 ../source/src/PixiEditor/Images/PixiEditorLogo.svg \

```suggestion
    install -Dm644 src/PixiEditor/Images/PixiEditorLogo.svg \
```

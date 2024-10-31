From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] nosqlbooster: init at 8.1.9
Date: Thu, 31 Oct 2024 13:30:48 +0000
Message-ID: <317454.rc1824460711@nixpkgs.nixlore.dev>
In-Reply-To: <317454.r2407985278@nixpkgs.nixlore.dev>
References: <317454@nixpkgs.nixlore.dev> <317454.r2407985278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317454#discussion_r1824460711
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/nosql-booster/package.nix b/pkgs/by-name/no/nosql-booster/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  inherit pname version src meta;
> +
> +  extraInstallCommands = ''
> +    install -m 444 -D ${appimageContents}/nosqlbooster4mongo.desktop $out/share/applications/nosqlbooster4mongo.desktop
> +    install -m 444 -D ${appimageContents}/usr/share/icons/hicolor/512x512/apps/nosqlbooster4mongo.png \
> +      $out/share/icons/hicolor/512x512/apps/nosqlbooster4mongo.png
> +    substituteInPlace $out/share/applications/nosqlbooster4mongo.desktop \
> +      --replace 'Exec=AppRun' 'Exec=${pname}'

```suggestion
      --replace-fail 'Exec=AppRun' 'Exec=${meta.mainProgram}'
```
